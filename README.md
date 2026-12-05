# IEEE 754 Half-Precision Floating-Point Adder

### SystemVerilog | FPGA | Digital Logic Design

A 16-bit IEEE 754 half-precision floating-point adder designed using SystemVerilog and implemented on the Intel DE10-Lite FPGA.

This project demonstrates floating-point arithmetic using modular hardware components, including exponent comparison, mantissa alignment, addition, normalization, and rounding.

## Features

- 16-bit FP16 floating-point addition for positive normalized operands
- Modular exponent subtractor
- Barrel right shifter using 2-to-1 multiplexers
- Carry-lookahead adder module
- Mantissa normalization and rounding
- 4×4 hexadecimal keypad input
- Four-digit HexBoard output display

## Hardware and Software

- **FPGA:** Intel DE10-Lite (MAX 10)
- **Language:** SystemVerilog
- **Design software:** Intel Quartus Prime
- **Simulation:** Questa
- **Input:** 4×4 hexadecimal keypad
- **Output:** External four-digit HexBoard

## Architecture

![FP16 Adder Architecture](docs/diagram.png)

## Simulation and Testing

The floating-point adder was tested using a self-checking SystemVerilog testbench. All five required positive-number addition cases passed in Questa simulation.

| Operation | Expected FP16 Result |
|---|---|
| 3.75 + 5.125 | `4870` |
| 9.5 + 0.5625 | `4908` |
| 6.25 + 3.375 | `48D0` |
| 15.5 + 1.125 | `4C28` |
| 7.75 + 2.35 (FP16 approximation) | `490D` |

## Project Evidence

**Simulation results**

![Questa Simulation](Screenshots/waveform_simulation.png)

**Quartus compilation**

![Quartus Compilation](Screenshots/quartus_compilation.png)

**RTL design**

![FP16 RTL](Screenshots/RTL_FP16TOP.png)

## Project Structure

- `src/` — SystemVerilog RTL modules
- `tb/` — Self-checking testbench
- `Quartus/` — FPGA project files
- `docs/` — Project report and architecture diagram
- `Screenshots/` — Simulation and implementation evidence

## Limitations

This implementation focuses on positive normalized FP16 operands. Complete IEEE 754 handling for negative values, subnormal numbers, NaNs, and all exceptional cases is outside the implemented scope.

## Author

Sagar Paudel

Computer Engineering | FPGA & Digital Logic Design