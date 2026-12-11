#############################################
####### Input name/age and display it #######
#############################################

.text
.globl main

main:
    # Prompt for the user's name
    la $a0, prompt_name     # Load address of prompt_name into $a0
    li $v0, 4               # Load instruction number to display a string into $v0
    syscall                 # System call to execute print the prompt string

    # Read the user's name
    la $a0, name            # Get address of string variable
    li $a1, 81              # Set string length
    li $v0, 8               # Service call number for reading string from keyboard
    syscall                 # System call to read String

    # Prompt for the user's age
    la $a0, prompt_age      # Load address of prompt_age into $a0
    li $v0, 4               # Load call code for displaying a string (4) into $v0
    syscall                 # System call to execute printing the string prompt

    # Read the user's age
    li $v0, 5               # Load call code for reading an integer (5) into $v0
    syscall                 # System call to execute reading an integer and store in $v0
    
    move $t1, $v0           # Store the age in $t1 from $v0

    # Print the greeting and name
    la $a0, endl            # Newline character
    li $v0, 4               # Load input for display
    syscall                 # Syscall: Print newline

    la $a0, greeting        # Address of greeting
    li $v0, 4               # Load input for display
    syscall                 # System call to execute the print greeting

    la $a0, name            # Address for the input display
    li $v0, 4               # Load input for display
    syscall                 # Syscall: Print the prompt_name

    la $a0, exclamation     # Address for the exclamation display
    li $v0, 4               # load input for display
    syscall                 # syscall: Print exclamation

    la $a0, endl            # Newline character
    li $v0, 4               # Load input for display
    syscall                 # Syscall: Print newline

    # Print the age message
    la $a0, age_prefix      # Address of age_prefix
    li $v0, 4               # Load input for display
    syscall                 # Syscall: Print age_prefix

    move $a0, $t1           # Move age from $t1 to $a0
    li $v0, 1               # Load input for display
    syscall                 # Syscall: Print prompt_age 

    la $a0, age_suffix      # Address of age_suffix
    li $v0, 4               # Load input for display
    syscall                 # Syscall: Print age_suffix

    # Exit the program
    li $v0, 10              # Load system call code for exiting the program (10) into $v0
    syscall                 # System call to exit the program

##### Data Section #####

.data
    prompt_name: .asciiz "Please enter your name: "     # Prompt for name input
    prompt_age:  .asciiz "Please enter your age: "      # Prompt for age input
    greeting:    .asciiz "Hello, "                      # Greeting
    age_prefix:  .asciiz "You are "                     # age_prefix
    age_suffix:  .asciiz " years old.\n"                # age_suffix
    endl:        .asciiz "\n"                           # Newline character
    exclamation: .asciiz "!"                            # exclamation
    name:        .space 82                              # Directive to initialize number of characters in string