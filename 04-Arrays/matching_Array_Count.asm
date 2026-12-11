####################################################################
######################## csc-211-302 ###############################
######################## 19 April 2025 #############################
######################## Matching Array Count ######################
####################################################################
######################## Registers #################################
#
# $t0 - index for array1
# $t1 - index for array2
# $t2 - array length
# $t3 - common count
# $t4 - current element from array1
# $t5 - current element from array2
# $s0 - base address of array1
# $s1 - base address of array2
#
####################################################################

.text
.globl main

main:
    li $t0, 0                                                       #index for array1
    li $t3, 0                                                       #common count
    li $t2, 10                                                      #array length

    la $s0, array1                                                  #base address of array1
    la $s1, array2                                                  #base address of array2

COMPARE_LOOP:
    beq $t0, $t2, END                                               #if index == length, end

    #Load array1[t0]
    mul  $t6, $t0, 4                                                #offset = t0 * 4
    add  $t6, $s0, $t6
    lw   $t4, 0($t6)                                                #t4 = array1[t0]

    li $t1, 0                                                       #reset array2 index

INNER_LOOP:
    beq $t1, $t2, NEXT

    #Load array2[t1]
    mul  $t7, $t1, 4
    add  $t7, $s1, $t7
    lw   $t5, 0($t7)

    # Compare
    bne $t4, $t5, SKIP
    addi $t3, $t3, 1                                                #match found

SKIP:
    addi $t1, $t1, 1
    j INNER_LOOP

NEXT:
    addi $t0, $t0, 1
    j COMPARE_LOOP

END:
    #Print label
    li $v0, 4
    la $a0, OUTPUT
    syscall

    #Print count
    li $v0, 1
    move $a0, $t3
    syscall

    #Exit
    li $v0, 10
    syscall

######################### DATA SECTION #############################

.data
array1:                 .word                   2, 8, 7, 0, -4, 6, 9, -5, 4, 13
array2:                 .word                   -1, 2, 9, 8, 4, 0, 4, 0, 4, 25
OUTPUT:                 .asciiz                 "Common numbers: "
