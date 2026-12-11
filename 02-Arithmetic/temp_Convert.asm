##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 6 March 2025 ############################
######################## Temperature Converter ###################
##################################################################

.text
.globl main

main:

    # Prompt for celsius input
    la $a0, prompt              # Load address prompt into $a0
    li $v0, 4                   # Load system call code for printing a string into $v0
    syscall                     # System call to print prompt

    # Get the celsius with fixed values for computation
    li $v0,6                    # Load system call code for inputting a single floating-point into $v0
    syscall                     # System call to read input into $f0

    # Load registers with fixed values for computation
    li.s $f6, 9.0
    li.s $f8, 5.0
    li.s $f10, 32.0

    # Convert celsius to fahrenheit
    mul.s $f2, $f0, $f6         # temp * 9
    div.s $f2, $f2, $f8         # (temp * 9) / 5
    add.s $f2, $f2, $f10        # ((temp * 9 )/5) + 32

    # Display output label
    la $a0, answer              # Load address of answer in $a0
    li $v0, 4                   # Load system call code for printing a string into #v0
    syscall                     # System call to print answer

    # Display the temperature
    mov.s $f12, $f2             # Move fahrenheit temperature from #f2 from #f12 for printing
    li $v0, 2                   # Load system call code for printing a single floating-point into $v0
    syscall                     # System call to display value in $f12

    # Display endline
    la $a0, endl                # load address of endl into $a0
    li $v0, 4                   # load system call code for printing a string into $v0
    syscall                     # system call to print endl 

    # Exit the program
    li $v0, 10                  # Load system call code for exiting the program (10) into $v0
    syscall                     # System call to exit the program

    ################# Data Selection #################

    .data

        prompt: .asciiz "Enter a celsius temperature: "             # Input prompt
        answer: .asciiz "The temperature in fahrenheit is: "        # Output label
        endl:   .asciiz  "\n"                                       # Newline character