##### Text Section #####

.text
.globl main

main:

	#Prep for array access
	la $t0, array			#Set $t0 as pointer to array
	lw $t1, count			#Store size of array (count) in $t1
	li $t2, 0				#Set loop control ($t2) to zero
	
	#Populate the array
INPUTSTART:					#Beginning of input loop
	#Prompt user to enter an integer
	la $a0, prompt
	li $v0, 4
	syscall
	
	#Read in user's integer
	li $v0, 5
	syscall
	
	#Store input in array
	sw $v0, ($t0)			#Store word: Value in $v0 to where $t0 is pointing
	
	#Move pointer ($t0) to next array element (1 word = 4 bytes)
	addi $t0, $t0, 4
	
	#Increment array counter
	addi $t2, $t2, 1
	
	#Check to see if array is at end
	blt $t2, $t1, INPUTSTART
	
INPUTEND:					#End of input loop
	
	#Prep for array access
	la $t0, array			#Reset $t0 as pointer to array
	li $t2, 0				#Reset loop control ($t2) to zero
	
	#Set min ($t3) and max ($t4) to first element
	lw $t3, ($t0)			#Load data where $t0 is pointing into $t3 (min)
	lw $t4, ($t0)			#Load data where $t0 is pointing into $t4 (max)
	
	#Advance array pointer
	addi $t0, $t0, 4
	
	#Advance loop counter
	addi $t2, $t2, 1
	
	#Find min and max
MINMAXSTART:				#Start of min/max loop
	#Load next array value into $t5
	lw $t5, ($t0)
	
	#Check if $t5 is not the new minimum ($t3)
	bge $t5, $t3, NOTMIN
	
	#Assign $t5 as the new minimum
	move $t3, $t5
	
NOTMIN:
	#Check if $t5 is not the new maximum ($t4)
	ble $t5, $t4, NOTMAX
	
	#Assign $t5 as the new maximum
	move $t4, $t5
	
NOTMAX:
	#Advance array pointer
	addi $t0, $t0, 4
	
	#Advance loop counter
	addi $t2, $t2, 1

	#Check to see if array is at end
	blt $t2, $t1, MINMAXSTART	

MINMAXEND:					#End of min/max loop
	#Print minimum Label
	la $a0, lblmin
	li $v0, 4
	syscall
	
	#Print minimum Value
	move $a0, $t3
	li $v0, 1
	syscall
	
	#Print newline
	la $a0, endl
	li $v0, 4
	syscall
	
	#Print maximum Label
	la $a0, lblmax
	li $v0, 4
	syscall
	
	#Print maximum Value
	move $a0, $t4
	li $v0, 1
	syscall
	
	#Print newline
	la $a0, endl
	li $v0, 4
	syscall
	
	#End the program
	li $v0, 10
	syscall
	
##### Data Section #####

.data

	count:	.word	6							#Number of elements in the array
	.align 2									#Align memory allocation to next available word (2^2 = 4 bytes)
	array:	.space	24							#Array of integers (6 x 4 bytes = 24)
	prompt:	.asciiz	"Enter an integer --->   "	#Input prompt
	lblmin:	.asciiz "Your minimum value:     "  #Label for the minimum output
	lblmax:	.asciiz "Your maximum value:     "  #Label for the maximum output
	endl:	.asciiz	"\n"						#Newline character