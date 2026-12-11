##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 7 March 2025 ############################
######################## SALES TAX ###############################
##################################################################

################### TEXT SECTION ###################

.text
.globl main

main:
    la $a0, prompt1
    li $v0, 4
    syscall                     # user prompt 1

    li $v0, 5
    syscall                     # prompt into $v0

    move $t0, $v0               # move first input into $t0

    la $a0, prompt2
    li $v0, 4
    syscall                     # user prompt 2

    li $v0, 5
    syscall                     # prompt into $v1

    move $t1, $v0               # move second input into $t0

    sub $t2, $t0, $t1           # subtact and store input into $t2

    sub $t3, $t1, $t0           # subtract and store input into $t2

    la $a0, endl
    li $v0, 4
    syscall                     # new line

    move $a0, $t0
    li $v0, 1
    syscall                     # print first integer

    la $a0, subtract
    li $v0, 4
    syscall                     # print subtract sign

    move $a0, $t1
    li $v0, 1
    syscall                     # print second integer 

    la $a0, equals
    li $v0, 4
    syscall                     # print equal sign

    move $a0, $t2
    li $v0, 1
    syscall                     # print difference

    la $a0, endl
    li $v0, 4
    syscall                     # new line

    la $a0, endl
    li $v0, 4
    syscall                     # new line

    move $a0, $t1
    li $v0, 1
    syscall                     # print first integer

    la $a0, subtract
    li $v0, 4
    syscall                     # print subtract sign

    move $a0, $t0
    li $v0, 1
    syscall                     # print second integer 

    la $a0, equals
    li $v0, 4
    syscall                     # print equal sign

    move $a0, $t3
    li $v0, 1
    syscall                     # print difference

    la $a0, endl
    li $v0, 4
    syscall                     # new line

    li $v0, 10
    syscall                     # end program

################## DATA SECTION ###################

.data 
    prompt1:        .asciiz     "Enter first integer: " 
    prompt2:        .asciiz     "Enter second integer: "
    endl:           .asciiz     "\n"
    subtract:       .asciiz     " - "
    equals:         .asciiz     " = "