##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 15 May 2025  ############################
######################## Ten Positive Integers Sum ###############
##################################################################
######################## Registers ###############################
#
# $t0 - Loop counter
# $t1 - loop limit
# $t2 - array address
# $t3 - Total
#
######################### TEXT SECTION ###########################

.text
.globl main

main:
    li $t0, 0
    li $t1, 10
    la $t2, num_space
    li $t3, 0

INPUT_LOOP:
    bge $t0, $t1, TOTAL                 #If i >= 10, exit loop

    # Print prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # Read integer
    li $v0, 5
    syscall
    sw $v0, ($t2)                       #Store integer in array

    blez $v0, SKIP_ADD                  #Skip negative and zero 
    add $t3, $t3, $v0                   #Add total

SKIP_ADD:
    addi $t2, $t2, 4                    #Move to next array spot
    addi $t0, $t0, 1                    #Increment loop counter
    j INPUT_LOOP

TOTAL:
    # Print sum message
    li $v0, 4
    la $a0, sum
    syscall

    # Print sum
    li $v0, 1
    move $a0, $t3
    syscall

    # Exit program
    li $v0, 10
    syscall

######################### DATA SECTION ###########################

.data
    
    prompt:                 .asciiz                 "Enter an integer: "
    sum:                    .asciiz                 "The sum of positive integers is: "
    numbers:                .align                  2
    num_space:              .space                  40