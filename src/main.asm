.data

# Display dimensions in pixels: 512 x 512 (128 x 128 units)
.globl imageBuffer		# Declare imageBuffer as global
imageBuffer: .space 0x100000	# Allocate space for 512 * 512 * 4 (each pixel is stored with a word)

.text

.globl main

main:
    addi $sp, $sp, -24		# Frame (24 bytes) for color argument
    li $t1, 0x00000000 		# Default color: black in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    la $t0, imageBuffer		# Load imageBuffer
    li $t2, 16384		# 16384 pixels (4x4 unit in pixels)
    li $t3, 0			# Counter

    # Clear display from previous session
    reset_display:
        sw $t1, ($t0)			# Paint pixel
        addiu $t0, $t0, 4		# Set pointer to next pixel
        addiu $t3, $t3, 1		# Increment counter
        bne $t3, $t2, reset_display	# Loop to start until last pixel is reached
        
    li $t1, 0x00FFFFFF 		# Color: white in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Player
    li $a0, 62		# x1
    li $a1, 4		# width
    li $a2, 88		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    
    li $t1, 0x004256d2 	# Color: light blue in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Bonnie start pos
    li $a0, 55		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x006c4b31		# Color: brown in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Freddy start pos
    li $a0, 62		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FFFF00 	# Color: yellow in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Chica start pos
    li $a0, 69		# x1
    li $a1, 4		# width
    li $a2, 26		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    li $t1, 0x00FF0000 	# Color: red in 24-bit RGB
    sw $t1, 16($sp)		# Save $t1 on stack
    
    # Foxy start pos
    li $a0, 18		# x1
    li $a1, 4		# width
    li $a2, 40		# y1
    li $a3, 4		# height
    jal rectFill	# Invoke rectFill procedure
    
    # Initial starting states for animatronics
    li $s2, 0
    li $s3, 0
    li $s4, 0
    li $s5, 0
    
    jal drawMap			# Invoke drawMap global procedure
    jal timerBattery		# Invoke timerBattery global procedure
    
    # Exit program (redundant)
    li $v0, 10
    syscall
    
    