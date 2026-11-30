# Win screen

.text

.globl winScreen

winScreen:
    addi $sp, $sp, -24		# Frame (24 bytes)
    sw $ra, 20($sp)		# Save $ra on stack
    
    la $t0, imageBuffer		# Load imageBuffer
    li $t1, 0x00000000 		# Color: black in 24-bit RGB
    li $t2, 16384		# 16384 pixels (4x4 unit in pixels)
    li $t3, 0			# Counter

    # Remove all animatronics from display
    erase_animatronics:
        lw $t2, ($t0)
        bne $t2, 0x00FFFFFF, paint_black
        paint_white:			# Change color to white if current pixel is white
            li $t1, 0x00FFFFFF		# Color: white in 24-bit RGB
            j end_cond			# Skip paint_white
        paint_black:			# Change color to black if current pixel is not white
            li $t1, 0x00000000		# Color: black in 24-bit RGB
        end_cond:
        
        li $t2, 16384			# Restore $t2 (16384 pixels)
        
        sw $t1, ($t0)				# Paint pixel
        addiu $t0, $t0, 4			# Set pointer to next pixel
        addiu $t3, $t3, 1			# Increment counter
        bne $t3, $t2, erase_animatronics	# Loop to start until last pixel is reached
        
    jal winSound

    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    
    jr $ra
