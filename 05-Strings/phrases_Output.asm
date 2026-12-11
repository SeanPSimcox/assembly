##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 4 May 2025  #############################
######################## Phrases Output ##########################
##################################################################
######################## Registers ###############################
#
# $t1 - user prompt1 input
# $t2 - user prompt2 input
#
######################### TEXT SECTION ###########################

.text
.globl main

main:

    la $a0, prompt1
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t1, $v0

    la $a0, prompt2
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t2, $v0

    #compare for msg output
    blt $t1, $t2, DO_MSG1

    #display msg2
    la $a0, msg2
    li $v0, 4
    syscall

    j DO_MSG3

DO_MSG1:
    la $a0, msg1
    li $v0, 4
    syscall

DO_MSG3:
    la $a0, msg3 
    li $v0, 4
    syscall

    li $v0, 10
    syscall

######################### DATA SECTION ###########################

.data
prompt1:                .asciiz                 "Enter value for t1: "
prompt2:                .asciiz                 "Enter value for t2: "
msg1:                   .asciiz                 "Bazinga!\n "
msg2:                   .asciiz                 "Kapow!\n"
msg3:                   .asciiz                 "Goodbye!\n"