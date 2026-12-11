########################## Text Section ##########################

.text
.globl main

main:

    #Set pointers and counters
    la $t0, array                   #Load base address of array into $t0
    li $t1, 5                       #Load size of array (5) into $t1
    li $t2, 0                       #Initialize loop control variable ($t2) to zero

    #Populate array
INPUT:
    #Display the prompt
    la $a0, prompt
    li $v0, 4
    syscall

    #Read in an integer
    li $v0, 5
    syscall

    #Store integer in array
    sw $v0, ($t0)                   #Store integer in $v0 to the current address of the array location sw(store word)

    #Increment pointer and counter
    addi $t0, $t0, 4                #Move array pointer to next element (+4 bytes)
    addi $t2, $t2, 1                #Increment loop control variable by +1

    #Branch back while counter < size of array
    blt $t2, $t1 INPUT

#ENDINPUT
ENDINPUT:                           #Technically not necessary, but helpful for reading closure

    #Display a newline 
    la $a0, endl
    li $v0, 4
    syscall

    #Label forthcoming output 
    la $a0, results
    li $v0, 4
    syscall

    #Reset pointers and counters
    la $t0, array                   #Load base address of array back into $t0
    li $t2, 0                       #Re-initialize loop control cairable ($t2) back to zero

    #Display the array
OUTPUT:
    #Print individual integer element 
    lw $t3, ($t0)                   #Load word from array[i] into $t3
    move $a0, $t3                   #Move array[i] value into $a0 for printing
    li $v0, 1                       #System call for printing an integer
    syscall

    #Display a newline 
    la $a0, endl
    li $v0, 4
    syscall

    #Increment pointer and counter
    addi $t0, $t0, 4                #Move array pointer to next element (+4 bytes)
    addi $t2, $t2, 1                #Increment loop control variable by +1

    #Branch back while counter < size of array
    blt $t2, $t1 OUTPUT

#ENDLOOP
ENDOUTPUT:                          #Technically not necessary, but visually "closes" loop

    #Display a newline 
    la $a0, endl
    li $v0, 4
    syscall

    #End program
    li $v0, 10
    syscall



########################## Data Section ##########################

.data

    prompt:         .asciiz         "Enter an integer ---> "    #User prompt        
    array:          .word           20                          #Array of 5 integers
    endl:           .asciiz         "\n"                        #Newline character
    results:        .asciiz         "Contents of the array:\n"     #Label of the array