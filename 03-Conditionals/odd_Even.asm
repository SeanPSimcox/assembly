##################################################################
######################## Sean Simcox #############################
######################## CSC-211-302 #############################
######################## 16 March 2025 ###########################
######################## ODD / EVEN ##############################
##################################################################

######################### TEXT SECTION ###########################

.text
.globl main

main:

    la $a0, prompt_parity
    li $v0, 4
    syscall                                     #display user prompt

    li $v0, 5
    syscall                                     #read user input

    move $t0, $v0                               #store user input in $t0

    li $t1, 2                                   #Store 2 in $t1 
    div $t0, $t1                                #(user input)/2
    mfhi $t2                                    #store remainder in $t2
    mflo $t3                                    #store quotient in $t3 (not needed) 

    beqz $t2, EVEN                              #IF $t2 == 0, branch to even
    la $a0, prompt_odd
    li $v0, 4
    syscall                                     #display odd prompt
    j ENDIF                                     #jump to endif to terminate

    EVEN:
        la $a0, prompt_even
        li $v0, 4
        syscall                                 #display even prompt

    ENDIF:
        la $a0, endl
        li $v0, 4
        syscall                                 #display the newline

        li $v0, 10
        syscall                                 #Execute (Exit)


######################### DATA SECTION ###########################

.data

    prompt_parity:          .asciiz         "Please enter a number to check its parity: "
    prompt_even:            .asciiz         "The parity of the number is even."
    prompt_odd:             .asciiz         "The parity of the number is odd."
    endl:                   .asciiz         "\n"