############ Text Section ############

.text
.globl main

main:

    # Get the first integer from user
    la $a0, prompt1             # Load address of prompt1 into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print prompt1 

    # Read in first integer
    li $v0, 5                   # Load system call code for inputting an integer into $v0
    syscall                     # System call to read in an integer into $v0

    # Move first integer into a temp register
    move $t0, $v0               # Move $v0 into $t0

    # Get the second integer from user
    la $a0, prompt2             # Load address of prompt2 into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print prompt1 

    # Read in second integer
    li $v0, 5                   # Load system call code for inputting an integer into $v0
    syscall                     # System call to read in an integer into $v0

    # Move second integer into a temp register
    move $t1, $v0               # Move $v0 into $t1

    # Add the 2 user integers
    add $t2, $t0, $t1           # Add $t0 and $t1, store in $t2  ($t2 = $t0 + $t1)

    # Ouput a blank line
    la $a0, endl                # Load address of endl into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to bring endl
    
    # Output first integer      
    move $a0, $t0               # Move $t0 into $a0 ##destination, source##
    li $v0, 1                   # Load system call code for printing an integer into $v0
    syscall                     # System call to print first integer

    # Output plus sign
    la $a0, plus                # Load adddress of plus into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print plus sign

    # Output second integer      
    move $a0, $t1               # Move $t1 into $a0 ##destination, source##
    li $v0, 1                   # Load system call code for printing an integer into $v0
    syscall                     # System call to print second integer

    # Output equal sign
    la $a0, equals              # Load adddress of equals into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print equal

    # Output sum
    move $a0, $t2               # Load address of $t2 into $a0
    li $v0, 1                   # Load system call code for printing an integer into $v0
    syscall                     # System call to print sum

    # Output end line
    la $a0, endl                # Load address of endl into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print endl

    # Exit the program
    li $v0, 10                  # Load system call code for exiting the program (10) into $v0
    syscall                     # System call to exit the program



############ Data Section ############

.data

    prompt1: .asciiz "Enter integer 1: "
    prompt2: .asciiz "Enter integer 2: "
    endl:    .asciiz "\n"
    plus:    .asciiz " + "
    equals:  .asciiz " = "