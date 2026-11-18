.text

.globl changeLeftDoorColor, changeRightDoorColor

changeLeftDoorColor:
	move $t1, $a0 # move door state to $t1
	
    	li $a0, 54		# x1
    	li $a1, 4		# width
    	li $a2, 88		# y1
    	li $a3, 4		# height
    	
    	j rect
    	
changeRightDoorColor:
	move $t1, $a0 # move door state to $t1
	
	li $a0, 70		# x1
    	li $a1, 4		# width
    	li $a2, 88		# y1
    	li $a3, 4		# height

rect:
    
    	la  $t0, imageBuffer
    	seq $t1, $t1, 0			# Flip $t1 (0 -> 1, 1 -> 0)
    	addi   $t1, $t1, 0x00FFFFFF	# Sets color to paint with

    	beq $a1, $zero, rect_return 	# Zero width: draw nothing
    	beq $a3, $zero, rect_return 	# Zero height: draw nothing

    	add $a1, $a1, $a0 		# x2 = width + x1
    	add $a3, $a3, $a2 		# y2 = height + y1
    	sll $a0, $a0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
    	sll $a1, $a1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
    	sll $a2, $a2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
    	sll $a3, $a3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
    	addu $t2, $a2, $t0 		# Row starting address (base + y1_scaled)
   	addu $a2, $t2, $a0 		# First row pixel starting address (base + y1_scaled + x1_scaled)

    	addu $a3, $a3, $t0 		# Ending row address (base + y2_scaled)
    	addu $a3, $a3, $a0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)
    
    	addu $t2, $t2, $a1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
    	li $t4, 0x200 		# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
    	#-----------------------------------------------------------------------------------------------------------------
    	rect_y_loop:
        	move $t3, $a2		# Pointer to current pixel to start x loops; start at top-left corner
                 
        	#-----------------------------------------------------------------------------------------------------------------
        	rect_x_loop:
            		sw $t1, ($t3) 		# Paint this pixel    
            		addiu $t3, $t3, 4 		# Increment byte address
            		bne $t3, $t2, rect_x_loop 	# Keep going if not past the right edge of the rectangle
        	#-----------------------------------------------------------------------------------------------------------------
    
        	# Continue Y loop for each row
        	addu $a2, $a2, $t4		# Advace one row (left-edge pointer)
        	addu $t2, $t2, $t4		# Advace one row (right-edge pointer)
        	bne $a2, $a3, rect_y_loop 	# Keep going if not exceeding the bottom of the rectangle
    	#-----------------------------------------------------------------------------------------------------------------

	rect_return:
    		jr $ra
    
    	
