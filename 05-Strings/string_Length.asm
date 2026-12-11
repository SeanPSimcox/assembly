0####################### Text Section #######################

.text
.globl main

main:

    #display Prompt
    la $a0, prompt
    li $v0, 4
    syscall

    #Read in user's string
    li $a1, 81                      #Set string length for reading
    la $a0, str                     #Get address of str variable
    li $v0, 8                       #System call for reading in string
    syscall

    #Initialize string pointer and character counter
    la $t2, str                     #Load starting addrss of str variable
    li $t1, -1                      #Set counter to 0

    #Count characters
WHILE:
    lb $t0, ($t2)                   #Get current byte from the string
    beqz $t0,ENDWHILE               #Exit loop when zero byte is found
    addi $t1, $t1, 1                #Increment character counter by one
    addi $t2, $t2, 1                #Increment string pointer by one

    j WHILE                         #End of loop - Go to WHILE label

ENDWHILE:
    #Label output
    la $a0, ans
    li $v0, 4
    syscall

    #Display length
    move $a0, $t1
    li $v0, 1
    syscall

    #Display newline
    la $a0, endl
    li $v0, 4
    syscall

    #End program
    li $v0, 10
    syscall

####################### Data Section #######################

.data

    prompt:         .asciiz         "Please enter some text:\n"         #Prompt user for string Data
    str:            .space          82                                  #String variable for user data
    ans:            .asciiz         "Text length is: "                  #Lable for ouput
    endl:           .asciiz         "\n"                                #Newline character