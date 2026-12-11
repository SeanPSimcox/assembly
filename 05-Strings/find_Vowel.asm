###################################################################
#Register Inventory
#
# $t0 = next character in phrase
# $t1 = index within the phrase
# $t2 = next vowel in vowel array
# $t3 = index in vowels array
# $t4 = vowel counter
#
####################################################################

######################### TEXT SECTION #############################

.text
.globl main

main:

    #prompt user for a phrase
    la $a0, prompt
    li $v0, 4
    syscall

    #read in phrase
    li $a1, 81                                                  #set max input length
    la $a0, string
    li $v0, 8
    syscall
 
    #display blank line
    la $a0, endl
    li $v0, 4
    syscall

    #initialize counter
    li $t1, 0                                                   #initialize index of phrase string
    li $t4, 0                                                   #initialize vowel counter 

    #loop to count vowels
COUNTSTART:                                                     #start of vowel counting loop

    #fetch next character
    lb $t0, string($t1)

    #check to see if at end of string
    beqz $t0, COUNTEND

    #initialize vowel index
    li $t3, 0


    #loop to check each vowel
    VOWELSTART:                                                     #start of checkin individual vowels

        #fetch vowel from vowels array
        lb $t2, vowels($t3)

        #check to see if at end of vowels array
        beqz $t2, VOWELEND

        #check if character is not curent vowel
        bne $t0,$t2, NOTVOWEL

        #increment vowel counter
        addi $t4,$t4, 1

        #vowel found
        j VOWELEND

        NOTVOWEL:
        
        #increment vowel index
        addi $t3,$t3, 1

        #go back to beginning of VOWELLOOP
        j VOWELSTART


    VOWELEND:                                                       #end of checking individual vowels

    #increment index in the phrase string
    addi $t1,$t1, 1

    #go back to beginning of COUNTLOOP
    j COUNTSTART

COUNTEND:                                                       #end of vowel counting loop

    #print output label
    la $a0, prompt
    li $v0, 4
    syscall

    #print vowel count
    move $a0,$t4
    li $v0, 1
    syscall

    #print newline
    la $a0, endl
    li $v0, 4
    syscall
    
    #end program
    li $v0, 10
    syscall



######################### DATA SECTION ############################

.data

    .align          2                                           #set to next whole word
    string:         .space          82                          #user's entered string
    vowels:         .asciiz         "aeiouAEIOU"                #array of vowels for checking
    
    prompt:         .asciiz         "Enter a phrase:\n"         #prompt for user data entry
    output:         .asciiz         "The vowel count: "         #label for output
    endl:           .asciiz         "\n"                        #newline character