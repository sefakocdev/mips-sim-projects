# 32-bit Single-Cycle MIPS Processor

This project implements a 32-bit single-cycle MIPS processor using Structural Verilog, designed to execute a subset of MIPS instructions including the mandatory move instruction.

## 📁 Project Structure

**Main Modules:**
- `mips.v` – Top-level module connecting all submodules.
- `register_block.v` – Implements 32 general-purpose registers.
- `instruction_block.v` – Reads instructions from instruction memory.
- `memory_block.v` – Handles data memory read/write operations (byte- and word-level).
- `control_unit.v` – Generates control signals based on the opcode.
- `alu.v` – Performs arithmetic and logic operations.
- `alu_control.v` – Generates ALU control signals based on function codes and ALUOp.
- `sign_extend.v` – Extends 16-bit immediate values to 32 bits.
- `shift_left_2.v` – Shifts addresses left by 2 bits (used in jumps and branches).

## ✅ Implemented Instructions

**R-Type:**
- add, sub, and, or, slt

**I-Type:**
- addi, subi, andi, ori
- lw, sw
- slti

**Custom:**
- move (Opcode: 100000)

## 🧪 Testing

Testbench included for simulation in Quartus or ModelSim.

**Inputs:**
- `instructions.mem` – Contains machine code instructions.
- `registers.mem` – Initial values for registers.
- `memory.mem` – Initial memory state.

**Outputs:**
- Modified versions of `registers.mem` and `memory.mem` after execution.

## ⚙️ Technical Details

- Instruction Memory Size: 1024 instructions (32-bit width)
- Data Memory Size: 256KB (18-bit addressing)
- Register Addressing: 5-bit
- Word Size: 32-bit
- Byte Operations: Supported for lb and sb
- Jump Addressing: Uses lower 10 bits of a 26-bit field, padded appropriately

## 💡 Design Notes

- ALU operation encoding aligns with the course’s project specifications.
- Structural Verilog used except for modules where behavioral logic is permitted (e.g., mips, memory_block).
- Modular and hierarchical design for ease of testing and extensibility.
- MOVE instruction is implemented as required, not using ALU.

## 📄 Requirements

To build and simulate this project, you need:
- Quartus Prime or ModelSim
- Basic understanding of Verilog and MIPS architecture
- Provided memory files:
  - `instructions.mem`
  - `registers.mem`
  - `memory.mem`
