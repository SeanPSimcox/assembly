.text
.globl main

main:
    # Initialize counter and limit
    li $t0, 1                       #Counter @ 1
    li $t1, 50                      #Set 50 limit

WHILE:
    bgt $t0, $t1, EXIT              #Exit loop $t0 > 50

    move $a0, $t0
    li $v0, 1
    syscall                         #Print integer

    #Modulus of 10
    li $t2, 10
    div $t0, $t2
    mfhi $t3
    bne $t3, 0, SPACE               #If remainders not 0 print space

    #Print Newline
    la $a0, endl
    li $v0, 4
    syscall
    j CONTINUE                      #Jump space

SPACE:
    la $a0, space
    li $v0, 4                       #Print string
    syscall

CONTINUE:
    addi $t0, $t0, 1                #Increment $t0 by 1
j WHILE                             #Jump to start of loop

EXIT:
    li $v0, 10
    syscall

.data
endl:       .asciiz        "\n"     # Newline character
space:      .asciiz        " "      # Space character