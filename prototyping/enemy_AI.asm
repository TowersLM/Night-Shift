.data
bonnie_path:	.word 0, 1, 2, 3, 4, 5
chica_path:	.word 0, 1, 2, 3, 4, 5
freddy_path:	.word 0, 1, 2, 3, 4, 5
foxy_path:	.word 0, 1, 2, 3

game_over_text: .asciiz "You Died"

.text

.globl enemyAI
enemyAI:
	la $a0, bonnie_path
	li $a1, 6
	jal update_bonnie
	
	la $a0, chica_path
	li $a1, 6
	jal update_chica
	
	la $a0, freddy_path
	li $a1, 6
	jal update_freddy
	
	la $a0, foxy_path
	li $a1, 4
	jal update_foxy
	
	j enemyAI
	
update_bonnie:
	move $t0, $a0	# $t0 = base address
	move $t1, $a1	# $t1 = path length
	la $t2, ($s0)	# $t2 = current position
	
update_bonnie_loop:
	bge $t2, $t1, game_over		# if current position > path length then end game
	
	# Draw a random number to make animatronic wait
	li $a1, 10
	li $v0, 42
	syscall
	mul $a0, $a0, 1000
	
	li $v0, 32
	syscall
	
	beq $t2, 1, choose_path_bonnie
	
	sll $t3, $t2, 2
	addu $t4, $t0, $t3
	lw $a0, 0($t4)	
	
	addiu $t2, $t2, 1
	move $s0, $t2
	jr $ra
	
update_chica:
	move $t0, $a0	# $t0 = base address
	move $t1, $a1	# $t1 = path length
	la $t2, ($s1)	# $t2 = current position
	
update_chica_loop:
	bge $t2, $t1, game_over		# if current position > path length then end game
	
	li $a1, 10
	li $v0, 42
	syscall
	mul $a0, $a0, 1000
	
	li $v0, 32
	syscall
	
	beq $t2, 1, choose_path_chica
	
	sll $t3, $t2, 2
	addu $t4, $t0, $t3
	lw $a0, 0($t4)
	
	addiu $t2, $t2, 1
	move $s1, $t2
	jr $ra
	
update_freddy:
	move $t0, $a0	# $t0 = base address
	move $t1, $a1	# $t1 = path length
	la $t2, ($s2)	# $t2 = current position
	
update_freddy_loop:
	bge $t2, $t1, game_over		# if current position > path length then end game
	
	li $a1, 6
	li $v0, 42
	syscall
	mul $a0, $a0, 1000
	
	li $v0, 32
	syscall
	
	sll $t3, $t2, 2
	addu $t4, $t0, $t3
	lw $a0, 0($t4)
	
	addiu $t2, $t2, 1
	move $s2, $t2
	jr $ra
	
update_foxy:
	move $t0, $a0	# $t0 = base address
	move $t1, $a1	# $t1 = path length
	la $t2, ($s3)	# $t2 = current position
	
	li $a1, 20
	li $v0, 42
	syscall
	mul $a0, $a0, 1000
	
	li $v0, 32
	syscall
	
update_foxy_loop:
	bge $t2, $t1, game_over		# if current position > path length then end game
	
	li $a0, 500
	li $v0, 32
	syscall
	
	sll $t3, $t2, 2
	addu $t4, $t0, $t3
	lw $a0, 0($t4)
	
	addiu $t2, $t2, 1
	move $s3, $t2
	j update_foxy_loop

game_over:
	la $a0, game_over_text
	li $v0, 4
	syscall
	
	li $v0, 10
	syscall
	
choose_path_bonnie:
	la $a1, 2
	li $v0, 42
	syscall
	
	beq $a0, 1, continue_path_bonnie
	
	addiu $t2, $t2, 3
	move $s0, $t2
	jr $ra
	
continue_path_bonnie:
	addiu $t2, $t2, 1
	move $s0, $t2
	j update_bonnie_loop
	
choose_path_chica:
	la $a1, 2
	li $v0, 42
	syscall
	
	beq $a0, 1, continue_path_chica
	
	addiu $t2, $t2, 3
	move $s1, $t2
	jr $ra
	
continue_path_chica:
	addiu $t2, $t2, 1
	move $s1, $t2
	j update_chica_loop
