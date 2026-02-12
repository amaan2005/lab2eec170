.data

k: .word 7
A: .word 15, 42, -22, 49, 83, 51, 59 # A [1x7] vector
B: .word 19 -73 62 30 -55 -21 31, -70 44 15 -56 73 -61 4, -93 -6 21 -80 65 -84 70, 66 -64 73 -28 49 -87 7, 8 58 15 30 62 -53 -91, 45 -66 61 46 -83 -87 -62, 18 31 66 6 96 36 77 # B[7x7] matrix stored in row major
C: .word 34, -52, 77, -51, -48, -88, -89 # C[1 x 7] initialized to some random values.


msg1:     .string "C = "
spc:      .string "  "
newln:    .string "\n"


# .text means the rest of the stuff is a program or instructions to the computer
.text
.globl main                         # make main available to all project files

main:                               # There should be one main

la x2, A 
la x3, B 
la x4, C 
lw x5, k      # x5 contains the dimension of your vector/matrix


# Step 1. call the function mvmult
jal x1, mvmult

#  Step 2. call the function printResult
jal x1, printResult



# Exit the program gracefully. Don't modify anything below this.  
   la a1, newln
    li a0, 4
    ecall

exit:
    addi a0, zero, 10 
    ecall


#YOUR CODE GOES HERE 

mvmult:

addi x9, x0, 0 #i=0
addi x16, x0, 0 #temporary var which stores C[i]
addi x17, x0, 0 #x=0 (another helper for a loop)
slli x18, x5, 2 #x18 = K*4

loop:
    slli x10, x9, 2 # x10=i*4
    add x11, x2, x0 # address for A[i]
    add x12, x3, x10 # address for B[i]
    blt x9, x5, start
    bge x9, x5, end

start:
    lw x13, 0(x11) #A[i]
    lw x14, 0(x12) #B[i]
    mul x15, x13, x14 #A[i]*B[i]
    add x16, x16, x15 # temporary var storing values which create C[i]
    addi x17, x17, 1 #incrementing x=x+1
    bge x17, x5, midloop
    addi x11, x11, 4 #A[i+1]
    add x12, x12, x18 #B[i+k]
    jal x0, start

midloop:
    add x19, x4, x10 #finding C[i] address
    sw x16, 0(x19) #storing the temporary value into C[i]
    addi x9, x9, 1 #increment i
    addi x16, x0, 0 #reset x16
    addi x17, x0, 0 #reset x17
    jal x0, loop #jump back to loop

end:
    jalr x0, x1, 0 #end

#END of your CODE

# Don't Touch this (BEGIN)

printResult:
# Code to print "C = "
    la a1, msg1
    li a0, 4
    ecall 

     la x4, C 
     lw x5, k      # x5 contains the dimension of your vector/matrix
      li x6, 0     # forloop index variable
forloop: 
      slli x7, x6, 2         # x7 has the offset
      add  x8, x4, x7       # x8 points to C[i]
      lw a1, 0(x8)          # a1 has element C[i]
      li a0, 1
      ecall                 #print C[i]

      la a1, spc           # print space
      li a0, 4
      ecall 

      addi x6, x6, 1   
      beq  x6, x5, L
      j forloop
L:  jalr x0, 0(x1)
