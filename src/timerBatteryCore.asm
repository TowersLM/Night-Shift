###############################################################################
# timerBatteryCore.asm  -  Night timer + power (battery) system
#
# Runs in MARS 4.5.
#
# CONTROLS (needs the keyboard MMIO tool, see below):
#   A = toggle LEFT door     D = toggle RIGHT door     Q = quit
#
# HOW TO RUN IN MARS:
#   1. Assemble (F3).
#   2. Tools -> "Keyboard and Display MMIO Simulator" -> click "Connect to MIPS".
#   3. Run (F5). Type keys in the LOWER (keyboard) box of that tool window.
#      Status output appears in the normal "Run I/O" panel.
#
# HOW IT WORKS:
#   - The night runs from 12 AM to 6 AM. Each in-game hour lasts HOUR_MS
#     milliseconds of real time (MARS syscall 30 gives the system clock).
#   - Every TICK_MS ms, power drains by the current "usage":
#         usage = BASE_DRAIN + DOOR_DRAIN * (number of closed doors)
#   - Power is stored in tenths of a percent (1000 = 100.0%).
#   - When power hits 0, the doors open and the night is lost.
#     Reaching 6 AM wins the night.
#
# To add more power users later (lights, cameras...), add their drain
# in get_usage.
###############################################################################

# ---------------- Tunable constants ----------------
.eqv HOUR_MS      20000     # real milliseconds per in-game hour (20s -> 2 min night)
.eqv TICK_MS      1000      # how often power drains (ms)
.eqv NIGHT_HOURS  6         # 12 AM -> 6 AM
.eqv MAX_POWER    1000      # 100.0% (stored in tenths of a percent)
.eqv BASE_DRAIN   2         # drain per tick with nothing on   (0.1% / tick)
.eqv DOOR_DRAIN   12         # extra drain per tick per closed door
.eqv LOOP_SLEEP   10        # ms to sleep each loop (keeps MARS responsive)

.eqv BONNIE_MIN_MS  3000	# Minimum time Bonnie to move
.eqv CHICA_MIN_MS   3000	# Minimum time Chica to move
.eqv FREDDY_MIN_MS  5000	# Minimum time Freddy to move
.eqv FOXY_MIN_MS    7000	# Minimum time Foxy to move

# ---------------- MMIO keyboard addresses ----------------
.eqv KEY_CTRL     0xffff0000   # bit 0 = 1 when a key is ready
.eqv KEY_DATA     0xffff0004   # ASCII of the key pressed

.data
# ---------------- Game state ----------------
# Make door states global so they can be read in enemyAI
.globl left_door
.globl right_door

power:       .word MAX_POWER
hour:        .word 0          # 0 = 12 AM, 1 = 1 AM, ... 6 = 6 AM
left_door:   .word 0          # 0 = open, 1 = closed
right_door:  .word 0
last_tick:   .word 0          # time (ms) of the last power tick
hour_start:  .word 0          # time (ms) the current hour began
dirty:       .word 1          # 1 = status changed, redraw needed

last_a_event: .word 0	      # stores time since last "a" keypress event
last_d_event: .word 0	      # stores time since last "d" keypress event

# Time of last move and wait time for each animatronic
.globl bonnie_last_move
.globl bonnie_interval
.globl chica_last_move
.globl chica_interval
.globl freddy_last_move
.globl freddy_interval
.globl foxy_last_move
.globl foxy_interval

bonnie_last_move: .word 0
bonnie_interval:  .word 0

chica_last_move:  .word 0
chica_interval:   .word 0

freddy_last_move: .word 0
freddy_interval:  .word 0

foxy_last_move:   .word 0
foxy_interval:    .word 0

# ---------------- Strings ----------------
str_intro:   .asciiz "=== NIGHT SHIFT ===\nA = left door, D = right door, Q = quit\n(Connect the Keyboard and Display MMIO Simulator and type there.)\n\n"
str_am:      .asciiz " AM"
str_power:   .asciiz "  | Power: "
str_pct:     .asciiz "%"
str_usage:   .asciiz "  | Usage: ["
str_bar_on:  .asciiz "#"
str_bar_end: .asciiz "]"
str_left:    .asciiz "  | Left: "
str_right:   .asciiz "  Right: "
str_open:    .asciiz "OPEN  "
str_closed:  .asciiz "CLOSED"
str_nl:      .asciiz "\n"
str_out:     .asciiz "\n*** The power has run out... the doors grind open. ***\nGAME OVER\n"
str_win:     .asciiz "\n*** 6 AM - You survived the night! ***\n"
str_quit:    .asciiz "\nYou left your shift early.\n"

.text
.globl timerBattery
###############################################################################
# timerBattery - set up, then loop: input -> timers -> draw -> check end conditions
###############################################################################
timerBattery:
    jal  init_game

game_loop:
    # --- current time -> $s0 ---
    li   $v0, 30                   # syscall 30: system time (low 32 bits in $a0)
    syscall
    move $s0, $a0
    
    # --- input ---
    jal  poll_input
    bnez $v0, game_quit            # Q pressed

    # --- timers ---
    move $a0, $s0
    jal  update_power
    move $a0, $s0
    jal  update_clock
    
    # --- check if an enemy needs to move ---
    move $a0, $s0
    jal  enemyAI

    # --- draw if something changed ---
    lw   $t0, dirty
    beqz $t0, check_end
    jal  print_status
    sw   $zero, dirty

check_end:
    lw   $t0, power
    blez $t0, game_power_out
    lw   $t0, hour
    bge  $t0, NIGHT_HOURS, game_win

    li   $v0, 32                   # syscall 32: sleep
    li   $a0, LOOP_SLEEP
    syscall
    j    game_loop

game_power_out:
    sw   $zero, left_door          # doors fail open
    sw   $zero, right_door
    jal  print_status
    la   $a0, str_out
    jal gameOverScreen
    j    game_exit
game_win:
    la   $a0, str_win
    jal winScreen
    j    game_exit
game_quit:
    la   $a0, str_quit
game_exit:
    li   $v0, 4
    syscall
    li   $v0, 10                   # exit
    syscall

###############################################################################
# init_game - reset state and start the clocks
###############################################################################
init_game:
    li   $t0, MAX_POWER
    sw   $t0, power
    sw   $zero, hour
    sw   $zero, left_door
    sw   $zero, right_door
    li   $t0, 1
    sw   $t0, dirty
    
    # Set time since last keypress events to 0
    sw $zero, last_a_event
    sw $zero, last_d_event

    li   $v0, 30                   # start both timers now
    syscall
    sw   $a0, last_tick
    sw   $a0, hour_start
    
    sw $a0, bonnie_last_move
    sw $a0, chica_last_move
    sw $a0, freddy_last_move
    sw $a0, foxy_last_move
    
    # Initial interval for Bonnie (3000–9000 ms)
    li $a0, 0
    li $a1, 6001			# Generate number from 0 to 6000
    li $v0, 42				# syscall 42: generate pseudorandom integer
    syscall
    addiu $a0, $a0, BONNIE_MIN_MS	# Add min time to generated number
    sw $a0, bonnie_interval
    
    # Initial interval for Chica (3000–9000 ms)
    li $a0, 0
    li $a1, 6001			# Generate number from 0 to 6000
    li $v0, 42				# syscall 42: generate pseudorandom integer
    syscall
    addiu $a0, $a0, CHICA_MIN_MS	# Add min time to generated number
    sw $a0, chica_interval
    
    # Initial interval for Freddy (5000–15000 ms)
    li $a0, 0
    li $a1, 10001			# Generate number from 0 to 10000
    li $v0, 42				# syscall 42: generate pseudorandom integer
    syscall
    addiu $a0, $a0, FREDDY_MIN_MS	# Add min time to generated number
    sw $a0, freddy_interval
    
    # Initial interval for Foxy (7000–20000 ms)
    li $a0, 0
    li $a1, 13001			# Generate number from 0 to 13000
    li $v0, 42				# syscall 42: generate pseudorandom integer
    syscall
    addiu $a0, $a0, FOXY_MIN_MS		# Add min time to generated number
    sw $a0, foxy_interval

    li   $v0, 4
    la   $a0, str_intro
    syscall
    jr   $ra

###############################################################################
# poll_input - non-blocking keyboard check
#   returns $v0 = 1 if the player quit, else 0
###############################################################################
poll_input:
    li   $v0, 0
    li   $t0, KEY_CTRL
    lw   $t1, 0($t0)
    andi $t1, $t1, 1
    beqz $t1, pi_done              # no key waiting

    li   $t0, KEY_DATA
    lw   $t1, 0($t0)               # reading the key clears the ready bit
    ori  $t1, $t1, 0x20            # force lowercase (A->a)

    beq  $t1, 'a', pi_left
    beq  $t1, 'd', pi_right
    beq  $t1, 'q', pi_quit
    
    j    pi_done
pi_left:
    # Check time since previous A event
    lw   $t3, last_a_event
    subu $t4, $s0, $t3

    # Update timestamp even when ignoring the event
    sw   $s0, last_a_event

    # Ignore repeated A events within 200 ms
    bltu $t4, 200, pi_done

    lw   $t2, left_door
    xori $t2, $t2, 1               # toggle 0 <-> 1
    sw   $t2, left_door
    
    addi $sp, $sp, -20
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack 
    sw $a2, 8($sp)	# Save $a2 on stack 
    sw $a1, 4($sp)	# Save $a1 on stack 
    sw $a0, 0($sp)	# Save $a0 on stack 
    
    move $a0, $t2 	# Set $a0 to door state
    jal changeLeftDoorColor
    
    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    j    pi_changed
pi_right:
    # Check time since previous D event
    lw   $t3, last_d_event
    subu $t4, $s0, $t3

    # Update timestamp even when ignoring the event
    sw   $s0, last_d_event

    # Ignore repeated D events within 200 ms
    bltu $t4, 200, pi_done

    lw   $t2, right_door
    xori $t2, $t2, 1
    sw   $t2, right_door
    
    addi $sp, $sp, -20
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack 
    sw $a2, 8($sp)	# Save $a2 on stack 
    sw $a1, 4($sp)	# Save $a1 on stack 
    sw $a0, 0($sp)	# Save $a0 on stack 
    
    move $a0, $t2 	# Set $a0 to door state
    jal changeRightDoorColor
    
    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
pi_changed:
    li   $t2, 1
    sw   $t2, dirty
    j    pi_done
pi_quit:
    li   $v0, 1
pi_done:
    jr   $ra

###############################################################################
# get_usage - returns $v0 = drain per tick for the current state
###############################################################################
get_usage:
    li   $v0, BASE_DRAIN
    lw   $t0, left_door
    beqz $t0, gu_right
    addi $v0, $v0, DOOR_DRAIN
gu_right:
    lw   $t0, right_door
    beqz $t0, gu_done
    addi $v0, $v0, DOOR_DRAIN
gu_done:
    jr   $ra

###############################################################################
# update_power - drain power for every full tick that has passed
#   $a0 = current time (ms)
###############################################################################
update_power:
    addi $sp, $sp, -8
    sw   $ra, 0($sp)
    sw   $s1, 4($sp)
    move $s1, $a0                  # $s1 = now

up_loop:
    lw   $t1, last_tick
    subu $t2, $s1, $t1             # elapsed since last tick (wrap-safe)
    bltu $t2, TICK_MS, up_done

    addiu $t1, $t1, TICK_MS        # consume one tick
    sw   $t1, last_tick

    jal  get_usage                 # $v0 = drain amount
    lw   $t3, power
    sub  $t3, $t3, $v0
    bgez $t3, up_store
    li   $t3, 0                    # clamp at 0
up_store:
    sw   $t3, power
    li   $t4, 1
    sw   $t4, dirty
    j    up_loop

up_done:
    lw   $ra, 0($sp)
    lw   $s1, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

###############################################################################
# update_clock - advance the in-game hour when HOUR_MS has passed
#   $a0 = current time (ms)
###############################################################################
update_clock:
    lw   $t1, hour_start
    subu $t2, $a0, $t1
    bltu $t2, HOUR_MS, uc_done

    li   $t3, HOUR_MS
    addu $t1, $t1, $t3
    sw   $t1, hour_start
    lw   $t4, hour
    addi $t4, $t4, 1
    sw   $t4, hour
    li   $t5, 1
    sw   $t5, dirty
    j    update_clock              # catch up if multiple hours passed
uc_done:
    jr   $ra

###############################################################################
# print_status - e.g. "12 AM  | Power: 87%  | Usage: [##]  | Left: CLOSED  Right: OPEN"
###############################################################################
print_status:
    addi $sp, $sp, -4
    sw   $ra, 0($sp)

    # --- hour (0 shows as 12) ---
    lw   $a0, hour
    bnez $a0, ps_hour
    li   $a0, 12
ps_hour:
    li   $v0, 1
    syscall
    li   $v0, 4
    la   $a0, str_am
    syscall

    # --- power percent, rounded up so it only shows 0% when truly empty ---
    li   $v0, 4
    la   $a0, str_power
    syscall
    lw   $t0, power
    addi $t0, $t0, 9
    li   $t1, 10
    div  $t0, $t1
    mflo $a0
    li   $v0, 1
    syscall
    li   $v0, 4
    la   $a0, str_pct
    syscall

    # --- usage bar ---
    li   $v0, 4
    la   $a0, str_usage
    syscall
    jal  get_usage
    move $t2, $v0
ps_bar:
    blez $t2, ps_bar_end
    li   $v0, 4
    la   $a0, str_bar_on
    syscall
    addi $t2, $t2, -1
    j    ps_bar
ps_bar_end:
    li   $v0, 4
    la   $a0, str_bar_end
    syscall

    # --- doors ---
    li   $v0, 4
    la   $a0, str_left
    syscall
    lw   $t0, left_door
    la   $a0, str_open
    beqz $t0, ps_left_print
    la   $a0, str_closed
ps_left_print:
    syscall

    la   $a0, str_right
    syscall
    lw   $t0, right_door
    la   $a0, str_open
    beqz $t0, ps_right_print
    la   $a0, str_closed
ps_right_print:
    syscall

    la   $a0, str_nl
    syscall

    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra
