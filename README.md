# 8-bit ALU using Verilog HDL

## Overview
Designed and simulated an 8-bit combinational Arithmetic Logic Unit (ALU) using Verilog HDL with eight operations and automated functional verification.

## Features
- 8-bit inputs and output
- 3-bit opcode
- ADD, SUB, AND, OR, XOR, NOT, LSL and LSR operations
- Carry and zero flags
- Self-checking testbench with 13 test cases

## Tools Used
Verilog HDL | EDA Playground | Icarus Verilog | EPWave

## Simulation Waveform

![ALU Waveform](simulation/alu_waveform.png)

## Repository Structure
- `rtl/` — RTL design
- `testbench/` — Functional verification
- `simulation/` — Waveform and simulation results

## Future Scope
- Parameterized bit width
- 16 ALU operations
- Overflow and negative flags
- FPGA synthesis and timing analysis
