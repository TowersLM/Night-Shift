.data

# Display dimensions in pixels: 512 x 512 (128 x 128 units)
imageBuffer: .space 0x100000	# Allocate space for 512 * 512 * 4 (each pixel is stored with a word)

.text

.globl main

main:
    li $t0, 0x00FFFFFF 	# Default color: white in 24-bit RGB
    
    # Testing
    #---------------------------------------------------------------------------------------------------------------------
    # Testing grid (8x8 units: This is just to see relative positions more clearly when marking positions)
    li $t0, 0x000000FF	# Color: blue in 24-bit RGB
    li $a0, 0		# x1
    li $a1, 8		# width
    li $a2, 0		# y1
    li $a3, 8		# height
    li $t6, 0		# row offset bool: 0-false, 1-true
    grid_loop_y:
    	bne $t6, $zero, condition_2	# If $t6 != 0, goto condition_2
    	    li $a0, 0			# x starts at 0
    	    li $t6, 1			# $t6 = 1 (row offset: true)
    	    j grid_loop_x
    	    
    	condition_2:
    	bne $t6, 1, grid_loop_x		# If $t6 != 1, goto grid_loop_x
    	    li $a0, 8			# x starts at 8
    	    li $t6, 0			# $t6 = 0 (row offset: false)
    	
        grid_loop_x:
            jal draw_rect		# Invoke draw_rect procedure
            addiu $a0, $a0, 16		# Increment x by 16 (skip a square)
            beq $a0, 128, grid_x_exit	# Row with no offset: exit loop when x is 128
            beq $a0, 136, grid_x_exit	# Row with offset: exit loop when x is 136
            j grid_loop_x		# Loop to start of grid_loop_x
        grid_x_exit:
            
        addiu $a2, $a2, 8		# Increment y by 8
        bne $a2, 128, grid_loop_y	# Exit outer loop when y is 128
    
    # Map
    #------------------------------------------------------
    # Rooms
    # Main room
    li $a0, 32		# x1
    li $a1, 64		# width
    li $a2, 32		# y1
    li $a3, 32		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Stage
    li $a0, 52		# x1
    li $a1, 24		# width
    li $a2, 23		# y1
    li $a3, 10		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East-wing-a
    li $a0, 100		# x1
    li $a1, 14		# width
    li $a2, 40		# y1
    li $a3, 24		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East-wing-b
    li $a0, 88		# x1
    li $a1, 22		# width
    li $a2, 68		# y1
    li $a3, 14		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # West-wing-a
    li $a0, 14		# x1
    li $a1, 14		# width
    li $a2, 36		# y1
    li $a3, 12		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # West-wing-b
    li $a0, 10		# x1
    li $a1, 18		# width
    li $a2, 52		# y1
    li $a3, 30		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East hallway
    li $a0, 74		# x1
    li $a1, 10		# width
    li $a2, 68		# y1
    li $a3, 32		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # West hallway
    li $a0, 44		# x1
    li $a1, 10		# width
    li $a2, 68		# y1
    li $a3, 32		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Security room (player location)
    li $a0, 58		# x1
    li $a1, 12		# width
    li $a2, 84		# y1
    li $a3, 12		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Connections
    # Main room to East-wing-a
    li $a0, 95		# x1
    li $a1, 6		# width
    li $a2, 44		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Main room to West-wing-a
    li $a0, 27		# x1
    li $a1, 6		# width
    li $a2, 39		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Main room to West-wing-b
    li $a0, 27		# x1
    li $a1, 6		# width
    li $a2, 55		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Main room to East hallway
    li $a0, 76		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # Main room to West hallway
    li $a0, 46		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East-wing-a to East-wing-b
    li $a0, 102		# x1
    li $a1, 6		# width
    li $a2, 63		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East-wing-b to East hallway
    li $a0, 83		# x1
    li $a1, 6		# width
    li $a2, 72		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # West-wing-b to West hallway
    li $a0, 27		# x1
    li $a1, 18		# width
    li $a2, 72		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # East hallway to Security room (right door)
    li $a0, 53		# x1
    li $a1, 6		# width
    li $a2, 87		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    
    # West hallway to Security room (left door)
    li $a0, 69		# x1
    li $a1, 6		# width
    li $a2, 87		# y1
    li $a3, 6		# height
    jal rect_nofill	# Invoke rect_nofill procedure
    #------------------------------------------------------
    
    #---------------------------------------------------------------------------------------------------------------------
    
    # Exit program
    li $v0, 10
    syscall

    # Draw hollow rectangle (no fill)
    rect_nofill:
        move $s0, $a0	# $s0 = $a0 is x1
        move $s1, $a1	# $s1 = $a1 is width
        move $s2, $a2	# $s2 = $a2 is y1
        move $s3, $a3	# $s3 = $a3 is height

        beq $s1, $zero, rect_nofill_return	# Zero width: draw nothing
        beq $s3, $zero, rect_nofill_return	# Zero height: draw nothing

        li $t0, 0x00FFFFFF 		# Color: white in 24-bit RGB

        la $t1, imageBuffer
        add $s1, $s1, $s0 		# x2 = width + x1
        add $s3, $s3, $s2 		# y2 = height + y1
        sll $s0, $s0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
        sll $s1, $s1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
        sll $s2, $s2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
        sll $s3, $s3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
        addu $t2, $s2, $t1 		# Row starting address (base + y1_scaled)
        addu $s2, $t2, $s0 		# First row pixel starting address (base + y1_scaled + x1_scaled)
        move $t5, $s2			# Save first row pixel starting address in $t5

        addu $s3, $s3, $t1 		# Ending row address (base + y2_scaled)
        addu $s3, $s3, $s0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)

        addu $t2, $t2, $s1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
        li $t4, 0x200 			# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
        #-----------------------------------------------------------------------------------------------------------------
        rect_nofill_y:
            move $t3, $s2			# Pointer to current pixel to start x loops; start at top-left corner
            seq $t1, $t3, $t5			# $t1 = 1 if current row is starting row
            
            bne $t1, $zero, rect_nofill_x	# Skip to rect_nofill_x if $t1 == 1
                addi $t5, $s3, -512		# Set $t5 to last row starting address
                seq $t1, $t3, $t5		# $t1 = 1 if current row is ending row
                 
            #-----------------------------------------------------------------------------------------------------------------
            rect_nofill_x:
                beq $t1, $zero, no_fill		# If $t1 == 1, draw entire line; else, draw only at start and end of row			
                    sw $t0, ($t3) 		# Paint this pixel
                no_fill:
                
                # Always paint start and end pixels of row
                addi $t2, $t2, -4		# Set $t2 to end pixel address
                beq $t3, $s2, draw_point	# If current pixel is start, draw pixel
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
            addu $s2, $s2, $t4			# Advace one row (left-edge pointer)
            addu $t2, $t2, $t4			# Advace one row (right-edge pointer)
            bne $s2, $s3, rect_nofill_y		# Keep going if not exceeding the bottom of the rectangle
        #-----------------------------------------------------------------------------------------------------------------

        # Return from the rectangle procedure
        rect_nofill_return:
        jr $ra
        
        
    # Draw rectangle (fill)
    draw_rect:
        move $s0, $a0	# $s0 = $a0 is x1
        move $s1, $a1	# $s1 = $a1 is width
        move $s2, $a2	# $s2 = $a2 is y1
        move $s3, $a3	# $s3 = $a3 is height

        beq $s1, $zero, rect_return 	# Zero width: draw nothing
        beq $s3, $zero, rect_return 	# Zero height: draw nothing

        la $t1, imageBuffer
        add $s1, $s1, $s0 		# x2 = width + x1
        add $s3, $s3, $s2 		# y2 = height + y1
        sll $s0, $s0, 2 		# Scale x1 value to bytes (4 bytes per pixel)
        sll $s1, $s1, 2 		# Scale x2 value to bytes (4 bytes per pixel)
        sll $s2, $s2, 9 		# Scale y1 value to bytes (128*4 bytes per display row)
        sll $s3, $s3, 9 		# Scale y2 value to bytes (128*4 bytes per display row)
        
        addu $t2, $s2, $t1 		# Row starting address (base + y1_scaled)
        addu $s2, $t2, $s0 		# First row pixel starting address (base + y1_scaled + x1_scaled)

        addu $s3, $s3, $t1 		# Ending row address (base + y2_scaled)
        addu $s3, $s3, $s0 		# Last row ending pixel address (base + y2_scaled + x1_scaled)

        addu $t2, $t2, $s1 		# And compute the ending address for first rectangle row (base + y1_scaled + x2_scaled)
        li $t4, 0x200 			# Offset per display row in bytes (0x200 = 512 = 128*4)
    	
        #-----------------------------------------------------------------------------------------------------------------
        rect_y_loop:
            move $t3, $s2		# Pointer to current pixel to start x loops; start at top-left corner
                 
            #-----------------------------------------------------------------------------------------------------------------
            rect_x_loop:
                sw $t0, ($t3) 			# Paint this pixel    
                addiu $t3, $t3, 4 		# Increment byte address
                bne $t3, $t2, rect_x_loop 	# Keep going if not past the right edge of the rectangle
            #-----------------------------------------------------------------------------------------------------------------
    
            # Continue Y loop for each row
            addu $s2, $s2, $t4		# Advace one row (left-edge pointer)
            addu $t2, $t2, $t4		# Advace one row (right-edge pointer)
            bne $s2, $s3, rect_y_loop 	# Keep going if not exceeding the bottom of the rectangle
        #-----------------------------------------------------------------------------------------------------------------

        # Return from the rectangle procedure
        rect_return:
        jr $ra
        
