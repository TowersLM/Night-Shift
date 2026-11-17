.data

# Display dimensions in pixels: 512 x 512 (128 x 128 units)
.globl imageBuffer
imageBuffer: .space 0x100000	# Allocate space for 512 * 512 * 4 (each pixel is stored with a word)

.text

.globl main

main:
    addi $sp, $sp, -24	# Frame (24 bytes) for imageBuffer and color arguments
    la $t0, imageBuffer	# Load imageBuffer to $t0
    sw $t0, 16($sp)	# Save $t0 on stack
    li $t1, 0x00FFFFFF 	# Default color: white in 24-bit RGB
    sw $t1, 20($sp)	# Save $t1 on stack
    
    # Testing
    #---------------------------------------------------------------------------------------------------------------------
    # Testing grid (8x8 units: This is just to see relative positions more clearly when marking positions)
    li $t1, 0x000000FF	# Color: blue in 24-bit RGB
    sw $t1, 20($sp)	# Save $t1 on stack	# Save $t0 on stack <--- SAVE COLOR ON STACK WHEN CALLING rectFill
    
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
            jal rectFill		# Invoke rectFill global procedure
            addiu $a0, $a0, 16		# Increment x by 16 (skip a square)
            beq $a0, 128, grid_x_exit	# Row with no offset: exit loop when x is 128
            beq $a0, 136, grid_x_exit	# Row with offset: exit loop when x is 136
            j grid_loop_x		# Loop to start of grid_loop_x
        grid_x_exit:
            
        addiu $a2, $a2, 8		# Increment y by 8
        bne $a2, 128, grid_loop_y	# Exit outer loop when y is 128
    #---------------------------------------------------------------------------------------------------------------------
    
    la $a0, imageBuffer		# Arg 1 for drawMap
    jal drawMap			# Invoke drawMap global procedure
    jal runTimer
    
    # Exit program
    li $v0, 10
    syscall
    
    
