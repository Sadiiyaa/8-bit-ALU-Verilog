# Parameterized ALU using Verilog HDL

## Overview
Designed and functionally verified a configurable Arithmetic Logic Unit supporting 8-bit, 16-bit and 32-bit architectures with 16 operations.

## Features
- Parameterized data width
- 4-bit opcode
- 16 arithmetic, logical, shift and rotate operations
- Carry, Zero, Negative and Overflow flags
- Reference-model-based self-checking testbench

## Functional Verification
- 28 directed and boundary test cases per configuration
- 1,600 randomized test cases per configuration
- 4,884 planned test cases across three configurations
- Verification logs available in the simulation directory

## Tools Used
Verilog HDL | EDA Playground | Icarus Verilog | EPWave

## Simulation Waveform
![Enhanced ALU Waveform](simulation/enhanced_alu_waveform.png)

## Repository Structure
- `rtl/` — RTL design
- `testbench/` — Functional verification
- `simulation/` — Waveforms and verification logs

## Future Scope
- Carry lookahead adder
- RTL synthesis
- Area, power and timing analysis
- Processor datapath integration
