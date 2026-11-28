# Game over screen

.text

.globl gameOverScreen

gameOverScreen:
    addi $sp, $sp, -24		# Frame (24 bytes) - outgoing stack arguments for rectNoFill
    sw $ra, 20($sp)		# Save $ra on stack
    
    la $t0, imageBuffer		# Load imageBuffer
    li $t1, 0x00FF0000 		# Color: red in 24-bit RGB
    li $t2, 16384		# 16384 pixels (4x4 unit in pixels)

    # Fill all negative space with red and change colored pixels to black
    fill_display_loop:
        lw $t2, ($t0)
        bne $t2, 0x00000000, paint_black
        paint_red:			# Change color to red if current pixel is black
            li $t1, 0x00FF0000		# Color: red in 24-bit RGB
            j end_cond			# Skip paint_red
        paint_black:			# Change color to black if current pixel is not black
            li $t1, 0x00000000		# Color: black in 24-bit RGB
        end_cond:
        
        li $t2, 16384			# Restore $t2 (16384 pixels)
        
        sw $t1, ($t0)				# Paint pixel
        addiu $t0, $t0, 4			# Set pointer to next pixel
        addiu $t3, $t3, 1			# Increment counter
        bne $t3, $t2, fill_display_loop		# Loop to start until last pixel is reached
        
        jal deathSound		# Invoke deathSound global procedure
    
    lw $ra, 20($sp)	# Restore $ra from stack
    addi $sp, $sp, 24	# Restore stack pointer
    
    jr $ra
