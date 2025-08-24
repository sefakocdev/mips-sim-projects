#################################
## Sefa KOÇ -- 11/11/2023
## Student id: 1901042663
## CS331 - Project 1 - Version 3
#################################


###########################################################################################################################
##	
##  	s0 - holds start of memory block for matrix
##	s1 - holds row count
##	s2 - holds column count
##	s3 - holds n
##  	s4 - holds matrix size (row*column)
##
###########################################################
##
##	Initial matrix value for bomb cells  ----> 3
##	Initial matrix value for empty cells ----> 0
##
###########################################################
##
##	Functions:
##		-start_game	-> Handle first second and calls play_game to handle other seconds
##		-play_game	-> The Most important function to calls recursively required functions to play game		
##	            - plant_bomb_to_empty_cells    ->	Put 3 to empty cells
##	            - time_reducer  		   ->	Reduce one value of all cells
##	            - detonate_adjacents   	   ->	When bomb detonate, detonate adjacent cells
##	            - exit_game			   ->	Print last version of matrix and exit from game
##
###########################################################################################################################

.data
prompt_row:     .asciiz "Enter the number of rows: "
prompt_col:     .asciiz "Enter the number of columns: "
prompt_n:    	.asciiz "Enter the n: "
prompt_input:    .asciiz "Enter an string in single line without white spaces. Put '_' between rows.\n'O' for bomb cells\n'.' for empty cells\n:  "
prompt_error:    .asciiz "INPUT STRING ERROR!\n ENTERED WRONG INPUT TYPE!\n"
prompt_output:    .asciiz "\n\t-Final State -\n"
newline:        .asciiz "\n"

input_string: .space 200  # Reserve 200 bytes for the input string

.text
.globl main

##########################################################################################################################
								# MAIN #
main:
	# Take input for row, column and n
	li $v0, 4
	la $a0, prompt_row
	syscall
	li $v0, 5
	syscall
	move $s1, $v0 # $s1 = row

	li $v0, 4
	la $a0, prompt_col
	syscall
	li $v0, 5
	syscall
	move $s2, $v0 # $s2 = column
	
	li $v0, 4
	la $a0, prompt_n
	syscall
	li $v0, 5
	syscall
	move $s3, $v0 # $s3 = n

	# Dynamically allocate memory block for row * column
	mul $s4, $s1, $s2   # $s4 = row * column
	li $v0, 9
	move $a0, $s4       # $a0 = Size of memory block
	syscall
	move $s0, $v0       # $s0 = Start of memory block
	
	# Prompt the user to enter a string
	li $v0, 4
	la $a0, prompt_input
	syscall

	# Read a string from the user
	li $v0, 8
	la $a0, input_string
	li $a1, 200	# Max size 200 bytes
	syscall
	
	# Function to fill the data matrix with integer inputs
	move $a0, $s0
	move $a1, $s4
	jal fill_matrix
	
	j start_game
	
###################################################################################################################################
								# Start Game #
# Funtion to start the game
# In first second calls time reducer and decrease n
# For the other second calls play_game to continue to game
# if n = 1 exit the game
start_game:
	# In the first second, to reduce the duration of bombs placed
	move $a1, $s0
	move $a2, $s4
	jal time_reducer
	
	subi $s3, $s3, 1 ## First second doing nothing else, decrease n
	
	bgtz $s3, play_game	# if n>1 start game
	j exit_game
	
###################################################################################################################################
								# Play Game #
# The most important function to call required functions n times.
# Sequentially calls:
#	            - plant_bomb_to_empty_cells
#	            - time_reducer
#	            - detonate_adjacents
#	            - exit if n == 0
play_game:
	# Call the plant_bomb_to_empty_cells.
	# Function to plant bomb to empty cells. Replace zeros with 4 in the matrix.(4 not 3 because in next step, in time_reducer, it will reduce to 3)
	move $a1, $s0
	move $a2, $s4
	jal plant_bomb_to_empty_cells
    
	# Call the time_reducer function to reduce one from all values
	move $a1, $s0
	move $a2, $s4
	jal time_reducer


	# Call the detonate adjacents function
	move $a0, $s0     # Pass the address of the matrix
	move $a1, $s1     # Pass the total number of rows
	move $a2, $s2     # Pass the total number of columns
	jal detonate_adjacents

	subi $s3, $s3, 1
	beqz $s3, exit_game
	j play_game
###################################################################################################################################
								# Exit Game #
# Funtion to print and close the game
exit_game:
	move $a0, $s0     # Pass the address of the matrix
	move $a1, $s1     # Pass the total number of rows
	move $a2, $s2     # Pass the total number of columns
	jal print_matrix
	
	# Exit the program
	li $v0, 10
	syscall

###################################################################################################################################
								# Matrix Filler #
# Function to fill the data matrix with integer inputs
# Reads all chars in input_string one by one
# If char is 'O', put 3 to integer matrix
# If char is '.', put 1 to integer matrix (Because it will decrease one in time_reducer in first second. It will zero.)
# If char is '_', skip this char
# If char is invalid, print error message and exit
fill_matrix:
	move $t0, $a0		# Starting address of integer array
	move $t1, $a1		# Number of cells
	la $t2, input_string	# Starting address of input string
	li $t3, 'O'		# Bomb Char
	li $t6, '.'		# Bomb Char
	li $t7, '_'		# Bomb Char
	
	j fill_matrix_loop
	
fill_matrix_loop:
	lb $t4, 0($t2)  # Load the character from string memory
	beq $t4, $t3, fill_load_bomb
	beq $t4, $t6, fill_load_empty
	bne $t4, $t7, fill_error
	addiu $t2, $t2, 1	# Move to the next string memory cell
	j fill_matrix_loop

fill_load_bomb:
	li $t5, 3         # Load 3 to $t0 register for bomb cell
	j fill_continue
	
fill_load_empty:
	li $t5, 1        # Load 0 to $t0 register for empty cell
	j fill_continue

fill_continue:
	sw $t5, 0($t0)		# store value of $t5 to 0($t0)
	addiu $t2, $t2, 1	# Move to the next string memory cell
	addiu $t0, $t0, 4	# Move to the next integer memory cell
	addi $t1, $t1, -1	# Decrement the remaining count of integers
	bnez $t1, fill_matrix_loop
	jr $ra
	
fill_error:
	li $v0, 4
	la $a0, prompt_error
	syscall
	
	# Exit the program
	li $v0, 10
	syscall
	
###################################################################################################################################
								# Bomb Planter #
# Function to plant bomb to empty cells. 
# Replace zeros with 4 in the matrix. (Because it will decrease one in time_reducer in next step. It will 3.)
plant_bomb_to_empty_cells:
	move $t0, $a2 # Remaining integer count
	move $t1, $a1 # Address of the current cell
	j plant_bomb_loop
	
plant_bomb_loop:
	lw $t2, 0($t1)    # Load an integer
	bgtz $t2, continue_plant_bomb_loop # Check if the integer is zero, skip replacing with 4
	li $t2, 4   # Replace zero with 4
	j continue_plant_bomb_loop

continue_plant_bomb_loop:
	sw $t2, 0($t1)    # Store the updated integer
	addiu $t1, $t1, 4  # Move to the next integer
	addi $t0, $t0, -1  # Decrement the remaining columns
	bnez $t0, plant_bomb_loop
	jr $ra
	
###################################################################################################################################
								# Time Reducer #
# Function to reduce one from all values in the matrix
time_reducer:
	move $t0, $a2 # Remaining integer count
	move $t1, $a1 # Address of the current cell
	j time_reduce_loop
	
time_reduce_loop:
	lw $t2, 0($t1)    # Load an integer
	subu $t2, $t2, 1   # Reduce one from the integer
	sw $t2, 0($t1)    # Store the updated integer
	addiu $t1, $t1, 4  # Move to the next integer
	addi $t0, $t0, -1  # Decrement the remaining integer count
	bnez $t0, time_reduce_loop
	jr $ra
	
###################################################################################################################################
								# Matrix Printer #
# Function to print the matrix
print_matrix:
	move $t0, $a0	# Address of the current element
	move $t1, $a1	# Total rows count
	move $t2, $a2	# Total columns count
	li $t3, 0	# Current row
	li $t4, 0	# Current column
	
	li $v0, 4	
	la $a0, prompt_output # print string to indicate output	
	syscall
	
	j print_matrix_loop

print_matrix_loop:
	beq $t4, $t2, print_reset_column
	lw $t5, 0($t0)    # Load an integer
	bgtz $t5, print_bomb
	li $v0, 11          # Print a dot if the value is less than zero
	li $a0, 46          # ASCII code for dot
	syscall
	j print_matrix_loop_continue
	
print_reset_column:
	li $t4, 0		# make column zero
	addi $t3, $t3, 1	# increase current row
	beq $t3, $t1, print_exit
	# Move to the next row
	li $v0, 4
	la $a0, newline
	syscall
	j print_matrix_loop

print_exit:
li $v0, 4
	la $a0, newline
	syscall
	jr $ra
			
print_bomb:
	li $v0, 11          # Print 'O' as an ASCII character if the value is greater than or equal to zero
	li $a0, 'O'         # ASCII code for '0'
	syscall
	j print_matrix_loop_continue

print_matrix_loop_continue:
	addi $t0, $t0, 4	# next address
	addi $t4, $t4, 1	# increase current column
	j print_matrix_loop

	
###################################################################################################################################
								# Detonate adjacents #
# Function to check and detonate adjacent indices
# If current element is zero and an adjacent element is not equal to zero, it sets that element to -1.
# Adjacent elements are checked in four directions: left, right, up, and down.
# 	-------- Deciding which adjacent element to detonate?  	-------- 
#	Assume current row is r, column is c. 
# 	Assume total row is R, column is C
#	if current element is zero and
#		if c > 0   ---> detonate left
#		if c < C-1 ---> detonate right
#		if r > 0   ---> detonate up
#		if r < R-1 ---> detonate down

detonate_adjacents:
	move $t0, $a0	# Address of the current element
	move $t1, $a1	# Total rows count
	move $t2, $a2	# Total columns count
	li $t3, 0	# Current row
	li $t4, 0 # Current column
	
	j detonate_adjacent_loop
	
detonate_adjacent_loop:
	beq $t4, $t2, detonate_reset_column
	lw $t5, 0($t0)      # Load the value at the address in $t0 into $t5
	beqz  $t5, detonate_continue   # Compare the loaded value with zero
	addi $t0, $t0, 4	# next address
	addi $t4, $t4, 1	# increase current column
	j detonate_adjacent_loop
	
detonate_reset_column:
	li $t4, 0	# make column zero
	addi $t3, $t3, 1	# increase current row
	beq $t3, $t1, exit_detonate
	j detonate_adjacent_loop
	
exit_detonate:
	jr $ra
			
detonate_continue:	
	bgt $t4, $zero, detonate_left_adjacent
	subi $t5, $t2, 1
	blt $t4, $t5, detonate_right_adjacent
	bgt $t3, $zero, detonate_up_adjacent
	subi $t6, $t1, 1
	blt $t3, $t6 detonate_down_adjacent
	addi $t0, $t0, 4	# next address
	addi $t4, $t4, 1	# increase current column
	j detonate_adjacent_loop

detonate_left_adjacent:
	addi $t7, $t0, -4     # address of left adjacent
	lw $t9, 0($t7)        # load value from left adjacent
	beq $t9, $zero, detonate_left_adjacent_continue	# skip the store if the value is zero
	li $t8, -1
	sw $t8, 0($t7)        # store -1 in left adjacent
	j detonate_left_adjacent_continue
    
detonate_left_adjacent_continue:
	subi $t5, $t2, 1
	blt $t4, $t5, detonate_right_adjacent
	bgt $t3, $zero, detonate_up_adjacent
	subi $t6, $t1, 1
	blt $t3, $t6 detonate_down_adjacent
	addi $t0, $t0, 4      # next address
	addi $t4, $t4, 1      # increase current column
	j detonate_adjacent_loop

	
detonate_right_adjacent:
	addi $t7, $t0, 4       # address of right adjacent
	lw $t9, 0($t7)         # load value from right adjacent
	beq $t9, $zero, detonate_right_adjacent_continue	# skip the store if the value is zero
	li $t8, -1
	sw $t8, 0($t7)         # store -1 in right adjacent
	j detonate_right_adjacent_continue 
    
detonate_right_adjacent_continue:
	bgt $t3, $zero, detonate_up_adjacent
	subi $t6, $t1, 1
	blt $t3, $t6 detonate_down_adjacent
	addi $t0, $t0, 4       # next address
	addi $t4, $t4, 1       # increase current column
	j detonate_adjacent_loop

detonate_up_adjacent:
	li $t8, 4
	mult $t8, $t2		# 4 * total column number
	mflo $t8		# $t8 holds: total column number * 4
	sub $t7, $t0, $t8	# make $t7 address of up adjacent
	lw $t9, 0($t7) 
	beq $t9, $zero, detonate_up_adjacent_continue	# skip the store if the value is zero
	li $t8, -1
	sw $t8, 0($t7)         # store -1 in right adjacent
	j detonate_up_adjacent_continue

detonate_up_adjacent_continue:
	subi $t6, $t1, 1
	blt $t3, $t6 detonate_down_adjacent
	addi $t0, $t0, 4       # next address
	addi $t4, $t4, 1       # increase current column
	j detonate_adjacent_loop

detonate_down_adjacent:
	li $t8, 4
	mult $t8, $t2		# 4 * total column number
	mflo $t8		# $t8 holds: total column number * 4
	add $t7, $t0, $t8	# make $t7 address of down adjacent
	lw $t9, 0($t7) 
	beq $t9, $zero, detonate_down_adjacent_continue	# skip the store if the value is zero
	li $t8, -1
	sw $t8, 0($t7)         # store -1 in right adjacent
	j detonate_down_adjacent_continue	
	
detonate_down_adjacent_continue:
	addi $t0, $t0, 4       # next address
	addi $t4, $t4, 1       # increase current column
	j detonate_adjacent_loop
