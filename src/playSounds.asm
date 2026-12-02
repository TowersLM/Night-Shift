# Play sound

.text

.globl deathSound
.globl winSound
.globl moveSound

deathSound:
    addi $sp, $sp, -20	# Make room on stack for 5 registers
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack
    sw $a2, 8($sp)	# Save $a2 on stack
    sw $a1, 4($sp)	# Save $a1 on stack
    sw $a0, 0($sp)	# Save $a0 on stack
        
    li $a0, 60		# Pitch
    li $a1, 1000	# Duration
    li $a2, 30		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 31		# syscall 31: play sound (asynchronous)
    syscall
        
    li $a0, 57		# Pitch
    li $a1, 1200	# Duration
    li $v0, 31		# syscall 31: play sound (asynchronous)
    syscall
        
    li $a0, 61		# Pitch
    li $a1, 1500	# Duration
    li $a2, 120		# Instrument
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall

    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    jr $ra
    
winSound:
    addi $sp, $sp, -20	# Make room on stack for 5 registers
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack
    sw $a2, 8($sp)	# Save $a2 on stack
    sw $a1, 4($sp)	# Save $a1 on stack
    sw $a0, 0($sp)	# Save $a0 on stack
        
    li $a0, 64		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 60		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 62		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 55		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 55		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 62		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 64		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall
    
    li $a0, 60		# Pitch
    li $a1, 1000	# Duration
    li $a2, 9		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 33		# syscall 33: play sound (synchronous)
    syscall

    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    jr $ra
    
moveSound:
    addi $sp, $sp, -20	# Make room on stack for 5 registers
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack
    sw $a2, 8($sp)	# Save $a2 on stack
    sw $a1, 4($sp)	# Save $a1 on stack
    sw $a0, 0($sp)	# Save $a0 on stack
        
    li $a0, 60		# Pitch
    li $a1, 350		# Duration
    li $a2, 30		# Instrument
    li $a3, 100 	# Volume 
    li $v0, 31		# syscall 31: play sound (asynchronous)
    syscall

    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    jr $ra


