# 32x32 RISC-V Register File

## Overview
A 32-bit register file designed in Verilog for an RV32I RISC-V processor.

## Architecture
- 32 registers, each 32 bits wide
- Two asynchronous read ports
- One synchronous write port
- 5-bit register addressing
- x0 hardwired to zero at the read interface
- Writes to x0 are ignored

## Design Details
- RTL: Verilog
- Simulation: Icarus Verilog
- Waveform analysis: GTKWave
- Linting: Verilator

## Verification
Six test cases successfully passed:

1. Read from x1
2. Simultaneous dual-port read
3. Verify x0 remains zero
4. Register overwrite
5. Same register accessed through both read ports
6. Asynchronous read verification

## Run Simulation

```bash
iverilog -g2012 -o simulation/register_file_sim rtl/register_file.v testbench/tb_register_file.v
vvp simulation/register_file_sim
