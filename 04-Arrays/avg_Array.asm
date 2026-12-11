##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 6 April 2025 ############################
######################## Array Average ###########################
##################################################################

######################### TEXT SECTION ###########################

.text
.globl main

main:

    #Initialize loop counter and array pointer
    li $t0, 0                           #i = 0 (loop counter)
    la $t1, array                       #$t1 = address of array

loop_input:
    #Prompt for input
    li $v0, 4                           #print_string syscall
    la $a0, prompt
    syscall

    #Read integer input
    li $v0, 5                           #read_int syscall
    syscall

    #Store integer in array
    sw $v0, 0($t1)                      #array[i] = input
    addi $t1, $t1, 4                    #$t1 += 4 (move to next array element)

    #Increment loop counter
    addi $t0, $t0, 1                    #i++

    #Check loop condition
    blt $t0, 10, loop_input             #if i < 10, loop

    #Reset array pointer and initialize sum
    la $t1, array                       #$t1 = address of array
    li $t2, 0                           #sum = 0

    #Calculate sum
    li $t0, 0                           #i = 0
loop_sum:
    lw $t3, 0($t1)                      #$t3 = array[i]
    add $t2, $t2, $t3                   #sum += array[i]
    addi $t1, $t1, 4                    #$t1 += 4
    addi $t0, $t0, 1                    #i++
    blt $t0, 10, loop_sum               #if i < 10, loop

    #Calculate average
    li $t3, 10                          #divisor = 10
    div $t2, $t3                        #$t2 / 10 (quotient in HI, remainder in LO)

    #Print average
    li $v0, 4
    la $a0, average
    syscall

    #Print Newline
    la $a0, endl
    li $v0, 4
    syscall

    #Print quotient
    li $v0, 4
    la $a0, quotient
    syscall

    mflo $a0                            #move quotient from LO to $a0
    li $v0, 1                           #print_int syscall
    syscall

    #Print Newline
    la $a0, endl
    li $v0, 4
    syscall

    #Print remainder
    li $v0, 4
    la $a0, remainder
    syscall

    mfhi $a0                            #move remainder from HI to $a0
    li $v0, 1
    syscall

    #Exit program
    li $v0, 10
    syscall




######################### TEXT SECTION ###########################

.data

    prompt:                     .asciiz                     "Enter an integer: "
    average:                    .asciiz                     "Average: "
    quotient:                   .asciiz                     "Quotient: "
    remainder:                  .asciiz                     "Remainder: "
    array:                      .space                      40                          # 10 integers * 4 bytes each
    endl:                       .asciiz                     "\n"                        # Newline character