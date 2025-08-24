# Bomberman Game – MIPS Assembly

## Overview
This project is a primitive version of the classic Bomberman game, implemented in MIPS Assembly. The game simulates bomb planting and detonation on a grid, following the rules described in the [HackerRank Bomberman Challenge](https://www.hackerrank.com/challenges/bomber-man/problem).

## Features
- User-defined grid size and simulation duration
- Interactive input for grid state, rows, columns, and time
- Bomb planting, detonation, and grid updates per Bomberman rules
- Modular design with multiple assembly subroutines
- Fully commented assembly code for educational clarity

## Project Versions
- **Version 1:** Fixed 16x16 grid, simulation ends at 3 seconds (max 85 pts)
- **Version 2:** Variable grid size, simulation ends at 3 seconds (max 100 pts)
- **Version 3:** Full implementation, user-defined grid size and simulation time (max 115 pts)
- **Version 4:** (Optional) Pathfinding from [0,0] to [max_i,max_j] avoiding bombs (max 130 pts)

## How It Works
1. **Input:**  
   - Number of rows, columns, and simulation seconds (`n`)
   - Grid input as a single string (use `O` for bombs, `.` for empty cells, `_` as row separator)

2. **Simulation Steps:**  
   - Bombs are planted and detonate according to Bomberman rules
   - Grid is updated each second
   - Final state is printed after `n` seconds

3. **Subroutines:**  
   - `main`: Handles user input and starts the game
   - `start_game`: Manages simulation loop
   - `play_game`: Core game logic
   - `exit_game`: Prints final grid and exits
   - `fill_matrix`: Parses input string into grid
   - `plant_bomb_to_empty_cells`: Plants bombs in empty cells
   - `time_reducer`: Reduces bomb timers
   - `print_matrix`: Displays grid state
   - `detonate_adjacents`: Handles bomb detonation and adjacent cell updates

## Requirements
- MARS MIPS Simulator
- No external compilers or code generators

## Learning Goals
- Practice generic programming in assembly
- Understand MIPS CPU logic and instruction set
- Learn how compilers translate high-level logic to assembly
