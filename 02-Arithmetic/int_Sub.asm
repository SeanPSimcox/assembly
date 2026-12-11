##################################################################
######################## Sean Simcox #############################
######################## csc-211-302 #############################
######################## 7 March 2025 ############################
######################## INTEGER SUBTRACTION #####################
##################################################################

################### TEXT SECTION ###################

.text
.globl main

main:
    la $a0, prompt_value
    li $v0, 4
    syscall                         # prompt user

    li $v0, 6
    syscall                         # store user input in float register $f0

    li.s $f1, 0.08                  # initialize 8% sales tax into $f1
    
    mul.s $f2, $f0, $f1             # multiply double float user * tax store in $f2
    add.s $f1, $f0, $f2             # add tax with user price store in $f1 as total

    la $a0, prompt_tax
    li $v0, 4
    syscall                         # output tax string prompt

    mov.s $f12, $f2                 # prepare double float for print in $f12

    li $v0, 2
    syscall                         # print out the tax amount

    la $a0, endl
    li $v0, 4
    syscall                         # new line

    la $a0, prompt_total
    li $v0, 4
    syscall                         # output total string prompt

    mov.s $f12, $f1                 # prepare double float for print in $f12

    li $v0, 2
    syscall                         # print out the tax amount

    la $a0, endl
    li $v0, 4
    syscall                         # new line

    li $v0, 10
    syscall                         # end program

################## DATA SECTION ###################

.data 
    prompt_value:       .asciiz                 "Enter the price: "
    prompt_tax:         .asciiz                 "Tax amount: "
    prompt_total:       .asciiz                 "Total cost: "
    endl:               .asciiz                 "\n"