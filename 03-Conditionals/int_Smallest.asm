##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 13 March 2025 ############################
######################## SMALLEST INTEGER ########################
##################################################################

######################### TEXT SECTION #############################

.text
.globl main

main:

    la $a0, prompt1
    li $v0, 4
    syscall                 #prompt 1

    li $v0, 5
    syscall                 #read first int input to $v0

    move $t0, $v0

    la $a0, prompt2
    li $v0, 4
    syscall                 #prompt 2

    li $v0, 5
    syscall                 #read second int input to $v0

    move $t1, $v0           #if $t0 < $t1 then branch to else label

    beq $t0, $t1, EQUAL     #if $t0 == $t1, then branch to EQUAL label

    la $a0, output
    li $v0, 4
    syscall                 #print output

    bgt $t0, $t1, ELSE      #if $t0 > $t1, then branch to ELSE label
    move $a0, $t0           #Therefore, $t0 > $t1. Move $t0 into $a0 for display as largest
    li $v0, 1               #Load call code to print an integer
    syscall                 #System, call to print $t0 (in $a0) as largest
    j ENDIF                 #Done with if, so jump over ELSE to ENDIF label

ELSE:                       #$t0 > $t1, so $t1 is smallest
    move $a0, $t1           #Move $t1 into $a0 for display as he lagest
    li $v0, 1               #Load call code to prin an integer 
    syscall                 #System call to print $t1 (in $a0) as largest
    j ENDIF                 #Done with else, so jump over EQUAL to ENDIF label

EQUAL:
    la $a0, equals          #Load Address if equals into $a0
    li $v0, 4               #load call for printing a string into $v0
    syscall                 #System call to print th equals message

ENDIF:                      #END of if branching
    la $a0, endl            #Load address of newline character into $a0
    li $v0, 4               #Load call code to print a newline character
    syscall                 #Sysem call to print newline character

    li $v0, 10              #Load machine instruction 10 (Exit) into register $v0
    syscall                 #Execute instruction $v0

######################### DATA SECTION #########################

.data

    prompt1:    .asciiz     "Enter first integer: "
    prompt2:    .asciiz     "Enter second integer: "
    output:     .asciiz     "The smallest integer is: "
    equals:     .asciiz     "The two numbers are equal"
    endl:       .asciiz     "\n" 