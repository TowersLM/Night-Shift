.data

# Display dimensions in pixels: 512 x 512 (128 x 128 units)
imageBuffer: .space 0x100000	# Allocate space for 512 * 512 * 4 (each pixel is stored with a word)

.text

.globl main

main:
    li $t0, 0x00FFFFFF # Color: white in 24-bit RGB
    
    # Testing
    #----------------------------------------------------------
    li $a0, 32		# x1
    li $a1, 64		# width
    li $a2, 32		# y1
    li $a3, 32		# height
    
    jal rect_nofill	# Invoke rect_nofill procedure
    
    li $a0, 42		# x1
    li $a1, 12		# width
    li $a2, 63		# y1
    li $a3, 32		# height
    
    jal rect_nofill	# Invoke rect_nofill procedure
    
    li $a0, 74		# x1
    li $a1, 12		# width
    li $a2, 63		# y1
    li $a3, 32		# height
    
    jal rect_nofill	# Invoke rect_nofill procedure
    
    li $t0, 0x00FF0000 # Color: red in 24-bit RGB
    li $a0, 46		# x1
    li $a1, 4		# width
    li $a2, 67		# y1
    li $a3, 4		# height
    
    jal draw_rect	# Invoke draw_rect procedure
    #----------------------------------------------------------
    
    # Exit program
    li $v0, 10
    syscall

    # Draw hollow rectangle (no fill)
    rect_nofill:
        # $a0 is x1
        # $a1 is width
        # $a2 is y1
        # $a3 is height

        beq $a1, $zero, rect_nofill_return	# Zero width: draw nothing
        beq $a3, $zero, rect_nofill_return	# Zero height: draw nothing

        li $t0, 0x00FFFFFF 		# Color: white in 24-bit RGB

        la $t1, imageBuffer
        add $a1, $a1, $a0 		# x2 = width + x1
        add $a3, $a3, $a2 		# y2 = height + y1
        sll $a0, $a0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
        sll $a1, $a1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
        sll $a2, $a2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
        sll $a3, $a3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
        addu $t2, $a2, $t1 		# Row starting address (base + y1_scaled)
        addu $a2, $t2, $a0 		# First row pixel starting address (base + y1_scaled + x1_scaled)
        move $t5, $a2			# Save first row pixel starting address in $t5

        addu $a3, $a3, $t1 		# Ending row address (base + y2_scaled)
        addu $a3, $a3, $a0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)

        addu $t2, $t2, $a1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
        li $t4, 0x200 			# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
        #-----------------------------------------------------------------------------------------------------------------
        rect_nofill_y:
            move $t3, $a2			# Pointer to current pixel to start x loops; start at top-left corner
            seq $t1, $t3, $t5			# $t1 = 1 if current row is starting row
            
            bne $t1, $zero, rect_nofill_x	# Skip to rect_x_loop if $t1 == 1
                addi $t5, $a3, -512		# Set $t5 to last row starting address
                seq $t1, $t3, $t5			# $t1 = 1 if current row is ending row
                 
            #-----------------------------------------------------------------------------------------------------------------
            rect_nofill_x:
                beq $t1, $zero, no_fill		# If $t1 == 1, draw entire line; else, draw only at start and end of row			
                    sw $t0, ($t3) 		# Paint this pixel
                no_fill:
                
                # Always paint start and end pixels of row
                addi $t2, $t2, -4		# Set $t2 to end pixel address
                beq $t3, $a2, draw_point	# If current pixel is start, draw pixel
                beq $t3, $t2, draw_point	# If current pixel is end, draw pixel
                j skip_draw			# Don't draw if pixel is neither start nor end of row
                draw_point:
                    sw $t0, ($t3) 		# Paint this pixel
                skip_draw:
                addi $t2, $t2, 4		# Restore $t2 to row ending address
                
                addiu $t3, $t3, 4 		# Increment byte address
                bne $t3, $t2, rect_nofill_x	# Keep going if not past the right edge of the rectangle
            #-----------------------------------------------------------------------------------------------------------------
    
            # Continue Y loop for each row
            addu $a2, $a2, $t4			# Advace one row (left-edge pointer)
            addu $t2, $t2, $t4			# Advace one row (right-edge pointer)
            bne $a2, $a3, rect_nofill_y		# Keep going if not exceeding the bottom of the rectangle
        #-----------------------------------------------------------------------------------------------------------------

        # Return from the rectangle procedure
        rect_nofill_return:
        jr $ra
        
        
    # Draw rectangle (fill)
    draw_rect:
        # $a0 is x1
        # $a1 is width
        # $a2 is y1
        # $a3 is height

        beq $a1, $zero, rect_return 	# Zero width: draw nothing
        beq $a3, $zero, rect_return 	# Zero height: draw nothing

        la $t1, imageBuffer
        add $a1, $a1, $a0 		# x2 = width + x1
        add $a3, $a3, $a2 		# y2 = height + y1
        sll $a0, $a0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
        sll $a1, $a1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
        sll $a2, $a2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
        sll $a3, $a3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
        addu $t2, $a2, $t1 		# Row starting address (base + y1_scaled)
        addu $a2, $t2, $a0 		# First row pixel starting address (base + y1_scaled + x1_scaled)

        addu $a3, $a3, $t1 		# Ending row address (base + y2_scaled)
        addu $a3, $a3, $a0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)

        addu $t2, $t2, $a1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
        li $t4, 0x200 			# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
        #-----------------------------------------------------------------------------------------------------------------
        rect_y_loop:
            move $t3, $a2		# Pointer to current pixel to start x loops; start at top-left corner
                 
            #-----------------------------------------------------------------------------------------------------------------
            rect_x_loop:
                sw $t0, ($t3) 			# Paint this pixel    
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
        jr $ra
        
