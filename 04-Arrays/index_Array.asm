###########################################################
#Register inventory
# $t0 - Array index
# $t1 - Size of array
# $t2 - Loop control variable
# $t3 - Array temp register for I/O
###########################################################

###################### Text Section #######################

.text
.globl main

main:

    #Initialize registers
    li $t0, 0                                               #Set array index to zero
    li $t1, 5                                               #Set array size to 5
    li $t2, 0                                               #Set loop control vairable to zero

    #Loop to populate array
STARTINPUT:
    
    #Prompt for integer
    la $a0, prompt
    li $v0, 4
    syscall

    #Read integer
    li $v0, 5
    syscall

    #Store integer into array
    move $t3, $v0
    sw $t3, array($t0)

    #Increment index and loop control variable
    addi $t0,$t0, 4                                         #Array inex (+1 word = +4 bytes
    addi $t2,$t2, 1                                         #Loop control

    #Branch back to top of loop if conter < Size
    blt $t2,$t1 STARTINPUT

ENDINPUT:                                                   #End of input loop
    #Label output
    la $a0, output
    li $v0, 4
    syscall

    #Re-initialize registers
    li $t0, 0                                               #Set array index to zero
    li $t2, 0                                               #Set loop control vairable to zero

    #Loop to print Array
STARTPRINT:
    
    #Get next element from Array
    lw $t3,array($t0)
    
    #Print arrat element
    move $a0,$t3
    li $v0, 1
    syscall

    #Prin newline character
    la $a0, endl
    li $v0, 4
    syscall

    #Increment index and loop control variable
    addi $t0,$t0, 4                                         #Array inex (+1 word = +4 bytes
    addi $t2,$t2, 1                                         #Loop control

    #Branch back to top of loop if conter < Size
    blt $t2,$t1 STARTPRINT

ENDPRINT:                                                   #End of print

#End the program
li $v0, 10
syscall

###################### Data Section #######################

.data

    .align           2                                      #Set memory alloaton to next whole word
    array:          .space                  20              #Array of 5 integer words

    prompt:         .asciiz         "Enter integer--->"     #Prompt for user input
    output:         .asciiz         "Array contents:\n"     #Label for outputting the array
    endl:           .asciiz                "\n"             #Newline character