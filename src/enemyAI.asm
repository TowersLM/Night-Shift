# Enemy AI

.data

# Print this string when killed by animatronic
game_over_str: .asciiz "\n*** You Died. ***\nGAME OVER\n"

.text

.globl enemyAI

enemyAI:
	addi $sp, $sp, -4	# Make room on stack
    	sw $ra, 0($sp)		# Save $ra on stack
    	
    	# Update each animatronic according to their movement intervals
	jal update_bonnie
	jal update_chica
	jal update_freddy
	jal update_foxy
	
    	lw $ra, 0($sp)		# Restore $ra from stack
    	addi $sp, $sp, 4	# Restore stack pointer
    	jr $ra
	
update_bonnie:
	addi $sp, $sp, -4	# Make room on stack
    	sw $ra, 0($sp)		# Save $ra on stack
    	
    	lw $t0, bonnie_last_move	# Load time of last move into $t0
    	subu $t1, $s0, $t0		# Subtract time of last move from current time
    	
    	lw $t2, bonnie_interval		# Load interval (wait time) into $t0
    	bltu $t1, $t2, movement_done	# Branch to movement_done if time since last move is less than interval
    	
    	sw $s0, bonnie_last_move	# Save time of last move to bonnie_last_move
    	
    	# Branch to respective procedure depending on current state/position
    	beq $s2, 0, bonnie_to_1
    	beq, $s2, 1, choose_path_bonnie
    	beq $s2, 2, bonnie_to_3
    	beq $s2, 3, bonnie_to_4
    	beq $s2, 4, bonnie_to_5
    	beq $s2, 5, bonnie_attack
    	
    	j movement_done
    	
bonnie_to_1:
	li $s2, 1	# Set Bonnie to state 1
	j bonnie_moved	# Jump to bonnie_moved
	
choose_path_bonnie:
	# Chose to move to position 2 or 4 from state 1
	li $a0, 0	# 0 (inclusive)
	li $a1, 2	# 2 (exclusive)
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	beqz $a0, bonnie_choose_2	# Branch to bonnie_choose_2 if $a0 is 0
	li $s2, 4			# Else, set Bonnie to state 4
	j bonnie_moved			# Jump to bonnie_moved
	
	bonnie_choose_2:
		li $s2, 2		# Set Bonnie to state 2
		j bonnie_moved		# Jump to bonnie_moved
	
bonnie_to_3:
	li $s2, 3	# Set Bonnie to state 3
	j bonnie_moved	# Jump to bonnie_moved
	
bonnie_to_4:
	li $s2, 4	# Set Bonnie to state 4
	j bonnie_moved	# Jump to bonnie_moved
	
bonnie_to_5:
	li $s2, 5	# Set Bonnie to state 5
	
bonnie_moved:
	jal moveSound	# Play moveSound
	jal bonniePos	# Update position on bitmap display
	
	# Generate next movement interval (3000-9000ms)
	li $a0, 0
	li $a1, 6001	# Generate number from 0 to 6000
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	addiu $a0, $a0, 3000	# Add minimum move time
	sw $a0, bonnie_interval	# Update bonnie_interval
	
	j movement_done
	
bonnie_attack:
	# Load left door state
	lw $t0, left_door

	# If door is open, end game
	beqz $t0, game_over
	
	# If door is closed, reset to state 0
	
bonnie_reset:
	li $s2, 0	# Reset to state 0
	j bonnie_moved	# Jump to bonnie_moved
	
update_chica:
	addi $sp, $sp, -4	# Make room on stack
    	sw $ra, 0($sp)		# Save $ra on stack
    	
    	lw $t0, chica_last_move	# Load time of last move into $t0
    	subu $t1, $s0, $t0		# Subtract time of last move from current time
    	
    	lw $t2, chica_interval		# Load interval (wait time) into $t0
    	bltu $t1, $t2, movement_done	# Branch to movement_done if time since last move is less than interval
    	
    	sw $s0, chica_last_move		# Save time of last move to chica_last_move
    	
    	# Branch to respective procedure depending on current state/position
    	beq $s3, 0, chica_to_1
    	beq, $s3, 1, choose_path_chica_1
    	beq $s3, 2, chica_to_3
    	beq $s3, 3, chica_to_4
    	beq, $s3, 4, choose_path_chica_4
    	beq, $s3, 5, chica_attack
    	
    	j movement_done
    	
chica_to_1:
	li $s3, 1	# Set Chica to state 1
	j chica_moved	# Jump to chica_moved
	
choose_path_chica_1:
	# Chose to move to position 2 or 4 from state 1
	li $a0, 0	# 0 (inclusive)
	li $a1, 2	# 2 (exclusive)
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	beqz $a0, chica_choose_2	# Branch to chica_choose_2 if $a0 is 0
	li $s3, 4			# Else, set Chica to state 4
	j chica_moved			# Jump to chica_moved
	
	chica_choose_2:
		li $s3, 2		# Set Chica to state 2
		j chica_moved		# Jump to chica_moved
	
chica_to_3:
	li $s3, 3	# Set Chica to state 3
	j chica_moved	# Jump to chica_moved
	
chica_to_4:
	li $s3, 4	# Set Chica to state 4
	j chica_moved	# Jump to chica_moved
	
choose_path_chica_4:
	# Chose to move to position 1, 3, or 5 from state 4
	li $a0, 0	# 0 (inclusive)
	li $a1, 3	# 3 (exclusive)
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	beqz $a0, chica_choose_1	# Branch to chica_choose_1 if $a0 is 0
	beqz $a0, chica_choose_3	# Branch to chica_choose_3 if $a0 is 1
	li $s3, 5			# Else, set bonnie to state 5
	j chica_moved			# Jump to chica_moved
	
	chica_choose_1:
		li $s3, 1		# Set Chica to state 1
		j chica_moved		# Jump to chica_moved
		
	chica_choose_3:
		li $s3, 3		# Set Chica to state 3
		j chica_moved		# Jump to chica_moved
	
chica_moved:
	jal moveSound	# Play moveSound
	jal chicaPos	# Update position on bitmap display
	
	# Generate next movement interval (3000-9000ms)
	li $a0, 0
	li $a1, 6001	# Generate number from 0 to 6000
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	addiu $a0, $a0, 3000	# Add minimum move time
	sw $a0, chica_interval	# Update chica_interval
	
	j movement_done
	
chica_attack:
	# Load right door state
	lw $t0, right_door

	# If door is open, end game
	beqz $t0, game_over
	
	# If door is closed, reset to state 0
	
chica_reset:
	li $s3, 0	# Reset to state 0
	j chica_moved	# Jump to chica_moved
	
update_freddy:
	addi $sp, $sp, -4	# Make room on stack
    	sw $ra, 0($sp)		# Save $ra on stack
    	
    	lw $t0, freddy_last_move	# Load time of last move into $t0
    	subu $t1, $s0, $t0		# Subtract time of last move from current time
    	
    	lw $t2, freddy_interval		# Load interval (wait time) into $t0
    	bltu $t1, $t2, movement_done	# Branch to movement_done if time since last move is less than interval
    	
    	sw $s0, freddy_last_move	# Save time of last move to freddy_last_move
    	
    	addiu $s4, $s4, 1		# Increment state (linear path)
    	bge $s4, 6, freddy_attack	# Branch to freddy_attack if past state 5
    	j freddy_moved			# Jump to freddy_moved
    	
    	j movement_done
	
freddy_moved:
	jal moveSound	# Play moveSound
	jal freddyPos	# Update position on bitmap display
	
	# Generate next movement interval (5000-15000ms)
	li $a0, 0
	li $a1, 10001	# Generate number from 0 to 10000
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	addiu $a0, $a0, 5000	# Add minimum move time
	sw $a0, freddy_interval	# Update freddy_interval
	
	j movement_done
	
freddy_attack:
	# Load right door state
	lw $t0, right_door

	# If door is open, end game
	beqz $t0, game_over
	
	# If door is closed, reset to state 0 after 2-4 attempts
	li $a0, 0	# 0 (inclusive)
	li $a1, 2	# 3 (exclusive)
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	beqz $a0, freddy_reset		# Reset to state 0 if generated number is 0
	beq $s4, 9, freddy_reset	# Guaranteed state reset after 4 movement attempts
	
	j movement_done
	
freddy_reset:
	li $s4, 0	# Reset to state 0
	j freddy_moved	# Jump to freddy_moved
	
update_foxy:
	addi $sp, $sp, -4	# Make room on stack
    	sw $ra, 0($sp)		# Save $ra on stack
    	
    	lw $t0, foxy_last_move		# Load time of last move into $t0
    	subu $t1, $s0, $t0		# Subtract time of last move from current time
    	
    	lw $t2, foxy_interval		# Load interval (wait time) into $t0
    	bltu $t1, $t2, movement_done	# Branch to movement_done if time since last move is less than interval
    	
    	sw $s0, foxy_last_move		# Save time of last move to foxy_last_move
    	
    	addiu $s5, $s5, 1		# Increment state (linear path)
    	bge $s5, 4, foxy_attack		# Branch to foxy_attack if past state 3
    	j foxy_run			# Jump to foxy_run
    	
    	j movement_done
	
foxy_moved:
	jal moveSound	# Play moveSound
	jal foxyPos	# Update position on bitmap display
	
	# Generate next movement interval when reset to state 0 (7000-20000ms)
	li $a0, 0
	li $a1, 13001	# Generate number from 0 to 13000
	li $v0, 42	# syscall 42: generate pseudorandom integer
	syscall
	
	addiu $a0, $a0, 7000	# Add minimum move time
	sw $a0, foxy_interval	# Update foxy_interval
	
	j movement_done
	
foxy_run:
	jal moveSound	# Play moveSound
	jal foxyPos	# Update position on bitmap display
	
	li $a0, 250		# Constant move time (250ms)
	sw $a0, foxy_interval	# Update foxy_interval (for run phase)
	
	j movement_done
	
foxy_attack:
	# Load left door state
	lw $t0, left_door

	# If door is open, end game
	beqz $t0, game_over
	
	# If door is closed, reset to state 0
	
foxy_reset:
	li $s5, 0	# Reset to state 0
	j foxy_moved	# Jump to foxy_moved (generate new waiting time until next run phase)
	
movement_done:
	lw $ra, 0($sp)		# Restore return address from stack
	addi $sp, $sp, 4	# Restore stack pointer
	jr $ra
	
game_over:
	jal gameOverScreen
	
	la $a0, game_over_str	# Load game_over_str
    	li $v0, 4		# syscall 4: print string
    	syscall
    	li $v0, 10     		# exit
    	syscall
	
