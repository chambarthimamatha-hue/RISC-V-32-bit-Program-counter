# 32-bit Program Counter – RISC-V Processor

## Project Overview
Designed and implemented a 32-bit Program Counter (PC) module using Verilog HDL as part of a RISC-V Single-Cycle Processor.

The Program Counter stores the address of the current instruction and updates the address to fetch the next instruction during processor execution.

## Features
- 32-bit Program Counter.
- Synchronous reset.
- Clock-based operation.
- Sequential instruction address updating.
- Verilog HDL implementation.

## Tools Used
- EDA Playground
- Verilog HDL

## Project Files
- `program_counter.v` – Main Program Counter design.
- `program_counter_tb.v` – Testbench for functional verification.

## Working Principle
The Program Counter updates its value on every active clock edge.

During normal operation:

PC = PC + 4

During reset:

PC = 0

## Project Status
Completed – Currently developing additional modules for a 32-bit RISC-V Single-Cycle Processor.
