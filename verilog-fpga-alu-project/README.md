# CSE 331-503 Project 2: MIPS ALU with MOD

## Overview

This project implements the Arithmetic Logic Unit (ALU) of a MIPS processor in Verilog, supporting a variety of 32-bit operations including AND, OR, XOR, NOR, LESS THAN, ADD, SUBTRACT, and MOD. The ALU receives two 32-bit inputs (A and B) and a 3-bit ALUop code to select the operation, outputting a 32-bit result.

## Features

- **ALU Operations:** Supports AND, OR, XOR, NOR, LESS THAN, ADD, SUBTRACT, and MOD as specified in the assignment.
- **MOD Operation:** Implemented as a sequential circuit using a control unit FSM and datapath, following the assignment's requirements. The MOD operation uses the ALU's subtractor for repeated subtraction.
- **CLA Adder:** Includes a 2-level Carry Look Ahead Adder for fast addition, as required.
- **Negative Values:** Both the adder and subtractor modules handle operations with negative values.
- **Structural Verilog:** All modules (except MOD) are implemented using structural Verilog, as per project rules.
- **Testbench:** A comprehensive Verilog testbench is provided to verify the accuracy of the ALU design.

## File Structure

- `alu.v` — Main ALU module implementing all required operations.
- `cla_adder.v` — 2-level Carry Look Ahead Adder module.
- `adder.v` — Adder module supporting negative values.
- `subtractor.v` — Subtractor module supporting negative values.
- `mod_cu.v` — MOD control unit (FSM) module.
- `mod_dp.v` — MOD datapath module (uses ALU subtractor).
- `mod.v` — Combined MOD module.
- `testbench.v` — Testbench for simulation and verification.

## MOD Implementation Details

- The MOD operation is performed by repeatedly subtracting B from A until the result is less than B.
- The control unit FSM manages the sequential process, as shown in the project PDF.
- The subtractor used in the MOD datapath is the same as the one designed for the ALU, meeting the bonus requirement.

## How to Run

1. Open the project in your preferred Verilog simulation environment.
2. Compile all modules.
3. Run the `testbench.v` to verify the ALU functionality and MOD operation.

## Notes

- All modules except MOD are implemented using structural Verilog.
- The MOD operation is implemented as a sequential circuit, with a dedicated FSM and datapath.
- The design meets all requirements specified in the project PDF, including the use of a 2-level CLA adder and reuse of the ALU subtractor in the MOD module.
