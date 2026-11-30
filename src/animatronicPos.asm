# Draw animatronics, update visual positions

.text

.globl bonniePos
.globl chicaPos
.globl freddyPos
.globl foxyPos

bonniePos:
    addi $sp, $sp, -24		# Frame (24 bytes)
    sw $ra, 20($sp)		# Save $ra on stack
    
    # Save argument registers on stack
    sw $a3, 12($sp)
    sw $a2, 8($sp)
    sw $a1, 4($sp)
    sw $a0, 0($sp)
    
    # Branch to according to current state
    beq $s2, 1, bonnie_state_1
    beq $s2, 2, bonnie_state_2
    beq $s2, 3, bonnie_state_3
    beq $s2, 4, bonnie_state_4
    beq $s2, 5, bonnie_state_5
    
bonnie_state_0:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 5
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 0
    li $a0, 55		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

bonnie_state_1:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 0
    li $a0, 55		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 1
    li $a0, 41		# x1
    li $a1, 4		# width
    li $a2, 44		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

bonnie_state_2:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 41		# x1
    li $a1, 4		# width
    li $a2, 44		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
   
    # Draw state 2
    li $a0, 15		# x1
    li $a1, 4		# width
    li $a2, 58		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

bonnie_state_3:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 2
    li $a0, 15		# x1
    li $a1, 4		# width
    li $a2, 58		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 3
    li $a0, 20		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

bonnie_state_4:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 41		# x1
    li $a1, 4		# width
    li $a2, 44		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Clear state 3
    li $a0, 20		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 4
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 76		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

bonnie_state_5:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 4
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 76		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 5
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra
    
chicaPos:
    addi $sp, $sp, -24		# Frame (24 bytes)
    sw $ra, 20($sp)		# Save $ra on stack
    
    # Save argument registers on stack
    sw $a3, 12($sp)
    sw $a2, 8($sp)
    sw $a1, 4($sp)
    sw $a0, 0($sp)
    
    # Branch to according to current state
    beq $s3, 1, chica_state_1
    beq $s3, 2, chica_state_2
    beq $s3, 3, chica_state_3
    beq $s3, 4, chica_state_4
    beq $s3, 5, chica_state_5
    
chica_state_0:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 5
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 0
    li $a0, 69		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

chica_state_1:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 0
    li $a0, 69		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Clear state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 73		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 1
    li $a0, 80		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

chica_state_2:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 80		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
   
    # Draw state 2
    li $a0, 107		# x1
    li $a1, 4		# width
    li $a2, 55		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

chica_state_3:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 2
    li $a0, 107		# x1
    li $a1, 4		# width
    li $a2, 55		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Clear state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 73		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 3
    li $a0, 102		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

chica_state_4:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 80		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Clear state 3
    li $a0, 102		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Clear state 5
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 73		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

chica_state_5:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 73		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00		# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 5
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra
    
freddyPos:
    addi $sp, $sp, -24		# Frame (24 bytes)
    sw $ra, 20($sp)		# Save $ra on stack
    
    # Save argument registers on stack
    sw $a3, 12($sp)
    sw $a2, 8($sp)
    sw $a1, 4($sp)
    sw $a0, 0($sp)
    
    # Branch to according to current state
    beq $s4, 1, freddy_state_1
    beq $s4, 2, freddy_state_2
    beq $s4, 3, freddy_state_3
    beq $s4, 4, freddy_state_4
    beq $s4, 5, freddy_state_5
    
freddy_state_0:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 5
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 94		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 0
    li $a0, 62		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

freddy_state_1:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 0
    li $a0, 62		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 1
    li $a0, 64		# x1
    li $a1, 4		# width
    li $a2, 48		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

freddy_state_2:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 64		# x1
    li $a1, 4		# width
    li $a2, 48		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
   
    # Draw state 2
    li $a0, 104		# x1
    li $a1, 4		# width
    li $a2, 45		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

freddy_state_3:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 2
    li $a0, 104		# x1
    li $a1, 4		# width
    li $a2, 45		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 3
    li $a0, 94		# x1
    li $a1, 4		# width
    li $a2, 75		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

freddy_state_4:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack

    # Clear state 3
    li $a0, 94		# x1
    li $a1, 4		# width
    li $a2, 75		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 80		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

freddy_state_5:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 4
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 80		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 5
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 94		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra
    
foxyPos:
    addi $sp, $sp, -24		# Frame (24 bytes)
    sw $ra, 20($sp)		# Save $ra on stack
    
    # Save argument registers on stack
    sw $a3, 12($sp)
    sw $a2, 8($sp)
    sw $a1, 4($sp)
    sw $a0, 0($sp)
    
    # Branch to according to current state
    beq $s5, 1, foxy_state_1
    beq $s5, 2, foxy_state_2
    beq $s5, 3, foxy_state_3
    
foxy_state_0:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 3
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 82		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FF0000 		# Color: red in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 0
    li $a0, 18		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

foxy_state_1:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 0
    li $a0, 18		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FF0000 		# Color: red in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 1
    li $a0, 44		# x1
    li $a1, 4		# width
    li $a2, 52		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

foxy_state_2:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 1
    li $a0, 44		# x1
    li $a1, 4		# width
    li $a2, 52		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FF0000 		# Color: red in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
   
    # Draw state 2
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 70		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

foxy_state_3:
    li $t1, 0x00000000 	# Color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Clear state 2
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 70		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FF0000 		# Color: red in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Draw state 3
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 82		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    jr $ra

