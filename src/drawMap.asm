# Draw map

.text

.globl drawMap

drawMap:
    addi $sp, $sp, -24	# Frame (24 bytes) - outgoing stack arguments for rectNoFill
    sw $ra, 20($sp)	# Save $ra on stack
    sw $a0, 16($sp)	# imageBuffer: 5th argument for rectNoFill
    
    # Rooms
    #--------------------------------------------------------------
    # Main room
    li $a0, 32		# x1
    li $a1, 64		# width
    li $a2, 32		# y1
    li $a3, 32		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Stage
    li $a0, 52		# x1
    li $a1, 24		# width
    li $a2, 23		# y1
    li $a3, 10		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East-wing-a
    li $a0, 100		# x1
    li $a1, 14		# width
    li $a2, 40		# y1
    li $a3, 24		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East-wing-b
    li $a0, 88		# x1
    li $a1, 22		# width
    li $a2, 68		# y1
    li $a3, 14		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # West-wing-a
    li $a0, 14		# x1
    li $a1, 14		# width
    li $a2, 36		# y1
    li $a3, 12		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # West-wing-b
    li $a0, 10		# x1
    li $a1, 18		# width
    li $a2, 52		# y1
    li $a3, 30		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East hallway
    li $a0, 74		# x1
    li $a1, 10		# width
    li $a2, 68		# y1
    li $a3, 32		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # West hallway
    li $a0, 44		# x1
    li $a1, 10		# width
    li $a2, 68		# y1
    li $a3, 32		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Security room (player location)
    li $a0, 58		# x1
    li $a1, 12		# width
    li $a2, 84		# y1
    li $a3, 12		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    #--------------------------------------------------------------
    
    # Connections
    #--------------------------------------------------------------
    # Main room to East-wing-a
    li $a0, 95		# x1
    li $a1, 6		# width
    li $a2, 44		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Main room to West-wing-a
    li $a0, 27		# x1
    li $a1, 6		# width
    li $a2, 39		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Main room to West-wing-b
    li $a0, 27		# x1
    li $a1, 6		# width
    li $a2, 55		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Main room to East hallway
    li $a0, 76		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # Main room to West hallway
    li $a0, 46		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East-wing-a to East-wing-b
    li $a0, 102		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East-wing-b to East hallway
    li $a0, 83		# x1
    li $a1, 6		# width
    li $a2, 72		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # West-wing-b to West hallway
    li $a0, 27		# x1
    li $a1, 18		# width
    li $a2, 72		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # East hallway to Security room (right door)
    li $a0, 53		# x1
    li $a1, 6		# width
    li $a2, 87		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    
    # West hallway to Security room (left door)
    li $a0, 69		# x1
    li $a1, 6		# width
    li $a2, 87		# y1
    li $a3, 6		# height
    jal rectNoFill	# Invoke rectNoFill procedure
    #--------------------------------------------------------------
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    
    jr $ra
