# Mark animatronic positions (for implementation/testing purposes)

.text

.globl markPositions

markPositions:
    addi $sp, $sp, -24	# Frame (24 bytes) - outgoing stack arguments for rectNoFill
    sw $ra, 20($sp)	# Save $ra on stack
    
    li $t1, 0x0094a4ea 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)	# Save $t1 on stack
    
    # Bonnie
    #--------------------------------------------------------------
    # Pos 0 (stage)
    li $a0, 55		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 1 (main room)
    li $a0, 41		# x1
    li $a1, 4		# width
    li $a2, 44		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 2 (left room top)
    li $a0, 15		# x1
    li $a1, 4		# width
    li $a2, 58		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 3 (left room bottom)
    li $a0, 20		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 4 (hallway)
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 76		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 5 (left door)
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    #--------------------------------------------------------------
    
    li $t1, 0x00b68761 	# Color: light brown in 24-bit RGB
    sw $t1, 16($sp)	# Save $t1 on stack
    
    # Freddy
    #--------------------------------------------------------------
    # Pos 0 (stage)
    li $a0, 62		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 1 (main room)
    li $a0, 64		# x1
    li $a1, 4		# width
    li $a2, 48		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 2 (right room)
    li $a0, 104		# x1
    li $a1, 4		# width
    li $a2, 45		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 3 (bottom right room)
    li $a0, 94		# x1
    li $a1, 4		# width
    li $a2, 75		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 4 (hallway)
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 80		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 5 (right door)
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 94		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    #--------------------------------------------------------------
    
    li $t1, 0x00f9e899	# Color: light yellow in 24-bit RGB
    sw $t1, 16($sp)	# Save $t1 on stack
    
    # Chica
    #--------------------------------------------------------------
    # Pos 0 (stage)
    li $a0, 69		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 1 (main room)
    li $a0, 80		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 2 (right room)
    li $a0, 107		# x1
    li $a1, 4		# width
    li $a2, 55		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 3 (bottom right room)
    li $a0, 102		# x1
    li $a1, 4		# width
    li $a2, 72		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 4 (hallway)
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 73		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 5 (right door)
    li $a0, 77		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    #--------------------------------------------------------------
    
    li $t1, 0x00f8a18c	# Color: light yellow in 24-bit RGB
    sw $t1, 16($sp)	# Save $t1 on stack
    
    # Foxy (for extra implementation)
    #--------------------------------------------------------------
    # Pos 0 (top right room)
    li $a0, 18		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 1 (main room)
    li $a0, 44		# x1
    li $a1, 4		# width
    li $a2, 52		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 2 (hallway 1)
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 70		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Pos 3 (hallway 2)
    li $a0, 47		# x1
    li $a1, 4		# width
    li $a2, 82		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    #--------------------------------------------------------------
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    
    jr $ra
