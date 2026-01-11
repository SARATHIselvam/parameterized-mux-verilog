# Parameterized MUX in Verilog HDL

This project implements a parameterized N:1 multiplexer using Verilog HDL.

## Features
- Configurable data width
- Configurable number of inputs
- Synthesizable RTL
- Complete testbench

## Parameters

| Parameter | Description |
|----------|-------------|
| WIDTH    | Bit width of each input |
| N        | Number of inputs |

## Folder Structure

rtl/        → RTL design  
tb/         → Testbench  
simulation/ → Waveforms  

## Example Usage

```verilog
param_mux #(8, 4) mux_inst (...);
