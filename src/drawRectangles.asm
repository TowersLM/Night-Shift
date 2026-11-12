# Draw rectangles

.text

.globl rectNoFill
.globl rectFill

# Draw hollow rectangle (no fill)
rectNoFill:
    addi $sp, $sp, -20	# Make room on stack for 5 registers
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack (height)
    sw $a2, 8($sp)	# Save $a2 on stack (y1)
    sw $a1, 4($sp)	# Save $a1 on stack (width)
    sw $a0, 0($sp)	# Save $a0 on stack (x1)
    
    lw $t0, 36($sp)	# Get imageBuffer from stack (20 + 16)
    li $t1, 0x00FFFFFF 	# Color: white in 24-bit RGB

    beq $a1, $zero, rect_nofill_return	# Zero width: draw nothing
    beq $a3, $zero, rect_nofill_return	# Zero height: draw nothing

    add $a1, $a1, $a0 		# x2 = width + x1
    add $a3, $a3, $a2 		# y2 = height + y1
    sll $a0, $a0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
    sll $a1, $a1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
    sll $a2, $a2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
    sll $a3, $a3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
    addu $t2, $a2, $t0 		# Row starting address (base + y1_scaled)
    addu $a2, $t2, $a0 		# First row pixel starting address (base + y1_scaled + x1_scaled)
    move $t5, $a2		# Save first row pixel starting address in $t5

    addu $a3, $a3, $t0 		# Ending row address (base + y2_scaled)
    addu $a3, $a3, $a0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)

    addu $t2, $t2, $a1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
    li $t4, 0x200 		# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
    #-----------------------------------------------------------------------------------------------------------------
    rect_nofill_y:
        move $t3, $a2			# Pointer to current pixel to start x loops; start at top-left corner
        seq $t0, $t3, $t5		# $t0 = 1 if current row is starting row
            
        bne $t0, $zero, rect_nofill_x	# Skip to rect_nofill_x if $t0 == 1
            addi $t5, $a3, -512		# Set $t5 to last row starting address
            seq $t0, $t3, $t5		# $t0 = 1 if current row is ending row
                 
        #-----------------------------------------------------------------------------------------------------------------
        rect_nofill_x:
            beq $t0, $zero, no_fill	# If $t0 == 1, draw entire line; else, draw only at start and end of row			
                sw $t1, ($t3) 		# Paint this pixel
            no_fill:
                
            # Always paint start and end pixels of row
            addi $t2, $t2, -4		# Set $t2 to end pixel address
            beq $t3, $a2, draw_point	# If current pixel is start, draw pixel
            beq $t3, $t2, draw_point	# If current pixel is end, draw pixel
            j skip_draw			# Don't draw if pixel is neither start nor end of row
            draw_point:
                sw $t1, ($t3) 		# Paint this pixel
            skip_draw:
            addi $t2, $t2, 4		# Restore $t2 to row ending address
                
            addiu $t3, $t3, 4 		# Increment byte address
            bne $t3, $t2, rect_nofill_x	# Keep going if not past the right edge of the rectangle
        #-----------------------------------------------------------------------------------------------------------------
    
        # Continue Y loop for each row
        addu $a2, $a2, $t4		# Advace one row (left-edge pointer)
        addu $t2, $t2, $t4		# Advace one row (right-edge pointer)
        bne $a2, $a3, rect_nofill_y	# Keep going if not exceeding the bottom of the rectangle
    #-----------------------------------------------------------------------------------------------------------------

    # Return from the rectangle procedure
    rect_nofill_return:
    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    jr $ra
        
        
# Draw rectangle (fill)
rectFill:
    addi $sp, $sp, -20	# Make room on stack for 5 registers
    sw $ra, 16($sp)	# Save $ra on stack
    sw $a3, 12($sp)	# Save $a3 on stack (height)
    sw $a2, 8($sp)	# Save $a2 on stack (y1)
    sw $a1, 4($sp)	# Save $a1 on stack (width)
    sw $a0, 0($sp)	# Save $a0 on stack (x1)
    
    lw $t0, 36($sp)	# Get imageBuffer from stack (20 + 16)
    lw $t1, 40($sp)	# Get color value from stack (20 + 20)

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

    # Return from the rectangle procedure
    rect_return:
    lw $a0, 0($sp)	# Restore $a0 from stack
    lw $a1, 4($sp)	# Restore $a1 from stack
    lw $a2, 8($sp)	# Restore $a2 from stack
    lw $a3, 12($sp)	# Restore $a3 from stack
    lw $ra, 16($sp)	# Restore $ra from stack
    addi $sp, $sp, 20	# Restore stack pointer
    
    jr $ra
