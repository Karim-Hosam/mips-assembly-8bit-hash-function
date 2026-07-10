.data
.text
hash_fn: 	lw $t0, 0($a1) 		#store the address of the input argument
		lw $t0, -3($t0) 		#store the word containing the input argument
		srl $t0,$t0,24		#store the value of the input argument in unicode
		addi $t0,$t0,-48 	#convert unicode to the actual input in decimal, *******($t0)=> value of 8 bits
		addi $t1,$zero,5 	# *******($t1)=> value of IV = 05
		
		add $s0,$zero,$zero 	#set main counter to zero, *******($s0)=> value of main loop counter
main_Loop:	slti $t8,$s0,4 		#check if main counter less than 4, *******($t8)=> condition
		beq $t8,$zero,Exit_main_Loop #exit main loop if condition failed
		srl $t2,$t0,24 		# *******($t2)=> value of 8 bits of the input
	 	xor $t3,$t1,$t2 		# *******($t3)=> value of x from the xor
	 	sll $t0,$t0,8 		#set the input to be ready for the next iteration for the second bit
	 	
	 	add $t6,$zero,$zero 	#set x^2 to zero, *******($t6)=> value of x^2
	 	add $t7,$zero,$zero 	#set counter to zero, *******($t7)=> value of loop counter
x2_Loop:		slt $t8,$t7,$t3 		#check if counter less than x, *******($t8)=> condition
		beq $t8,$zero,Exit_x2_Loop #exit loop if condition failed
	 	add $t6,$t6,$t3	 	#add x
	 	addi $t7,$t7,1		#increase counter
	 	j x2_Loop
Exit_x2_Loop:
		 	
Func_1st_term:	sll $t4,$t6,8 		#set the value of first term to 256x^2, *******($t4)=> value of first term of function
		sll $t9,$t6,5 		#set a temporary value of 32x^2, *******($t9)=> value of temporary sll
		sub $t4,$t4,$t9 		# First term = 256x^2 - 32x^2 = 224x^2
		sll $t9,$t6,1 		#set a temporary value of 2x^2
		sub $t4,$t4,$t9 		# First term = 224x^2 - 2x^2 = 222x^2
		sub $t4,$t4,$t6 		# First term = 222x^2 - x^2 = 221x^2
		
Func_2ndt_term:	sll $t5,$t3,6 		#set the value of second term to 64x, *******($t5)=> value of second term of function
		sll $t9,$t3,3 		#set a temporary value of 8x, *******($t9)=> value of temporary sll
		sub $t5,$t5,$t9 		# Second term = 64x - 8x = 56x
		sll $t9,$t3,1 		#set a temporary value of 2x
		sub $t5,$t5,$t9 		# Second term = 56x - 2x = 54x
		sub $t5,$t5,$t3 		# Second term = 54x - x = 53x
		
Func_output:	sub $t1,$t5,$t4 		#set the value of Function = - 221x^2 + 53x, ******($t1)=> value of Function Output
		addi $t1,$t1,-106 	#set the value of Function = - 221x^2 + 53x - 106
		andi $t1,$t1,255
		
		addi $s0,$s0,1		#increase main counter
	 	j main_Loop
		
Exit_main_Loop:	add $t0, $zero, $zero
		lui $t0, 4097 		#set the address 0x1001000 to $t0
		sw $t1, 0($t0) 		#set the value of $t1 (output hash value) into address 0x1001000
		add $v0,$t1,$zero 	#set the value of $t1 (output hash value) into $v0
		add $s0,$t1,$zero 	#set the value of $t1 (output hash value) into $s0
	 	addi $v0,$zero,10
	 	syscall	 
	
