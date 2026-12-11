#############################################
###### Input an integer and display it ######
#############################################

.text
.globl main

main:
    la $a0,prompt   # Load address of prompt into $a0
    li $v0,4        # Load call code for displaying a string (4) into $v0
    syscall         # System call to execute printing the string prompt

    li $v0,5        # Load call code for reading an integer (5) into $v0
    syscall         # System call to execute reading an integer and store in $v0

    move $t0,$v0    # Move the integer in $v0 into $t0

    la $a0,output   # Load address of output into $a0
    li $v0,4        # Load call code for displaying a string (4) into $v0
    syscall         # System call to execute printing the output string

    move $a0,$t0    # Move the integer in $t0 into $a0
    li $v0,1        # Load call code for displaying an integer (1) into $v0
    syscall         # System call to execute printing the integer

    la $a0,endl     # Load address of newline character into $a0
    li $v0,4        # Load call code for displaying a string (4) into $v0
    syscall         # System call to execute printing the newline character

    li $v0,10       # Load call code for exiting the program (10) into $v0
    syscall         # System call to exit the program


##### Data Section #####

.data 

    prompt: .asciiz "Enter an integer ---> "        # Prompt for the user input
    output: .asciiz "Your number was: "             # Label for the output
    endl:   .asciiz "\n"                            # Newline character