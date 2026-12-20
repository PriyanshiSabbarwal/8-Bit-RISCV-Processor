# 8-Bit-RISCV-Processor
8-Bit RISC Processor (Verilog)  This project implements an 8-bit single-cycle RISC processor using Verilog HDL. The processor was designed and simulated in Xilinx Vivado .
8-Bit RISC Processor

Overview

This project implements an 8-bit Single-Cycle RISC Processor using Verilog HDL. It demonstrates the fundamental concepts of processor architecture, including instruction execution, arithmetic and logic operations, register management, and memory access.

The processor was developed as a learning project to understand RTL design, digital logic, and hardware implementation using Xilinx Vivado.

Features

- 8-bit Processor Architecture
- Single-Cycle Execution
- Program Counter (PC)
- Instruction Memory
- Register File (8 Registers)
- Arithmetic Logic Unit (ALU)
- Control Unit
- Data Memory
- Behavioral Simulation

Supported Instructions

- ADD
- SUB
- AND
- OR
- XOR
- LOAD
- STORE

Project Structure

├── program_counter.v
├── instruction_memory.v
├── control_unit.v
├── register_file.v
├── alu.v
├── data_memory.v
├── top.v
└── top_tb.v

Tools Used

- Verilog HDL
- Xilinx Vivado

Learning Outcomes

- RTL design using Verilog
- Processor datapath and control design
- Modular hardware development
- Functional simulation and verification
- Digital system design fundamentals

Future Improvements

- Branch and Jump Instructions
- Immediate Operations
- Shift Instructions
- Status Flags (Zero, Carry, Overflow)
- Expanded Instruction Set
- Pipeline Architecture

Author

Priyanshi Sabbarwal
