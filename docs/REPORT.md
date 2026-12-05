# Term Project — Short Report

**Course:** CSE 3341  Fall 2026  
**Project:** IEEE 754 Half-Precision Floating-Point Adder  
**Student name:** sagar paudel  


## 1. Project summary

This project implement a 16 bit IEEE 754 half-precision floating poiint adder using systemverilog on DE10-Lite FPGA. Two operand are entered using 4*4 hexadecimal keypad. kEY 0 reset , KEY 1 clears the screen,KEY 2 stores operand A, Key3 stores operand B and KEY4 captures the calculated result. The adders compares the exponents,align the mantissas using a barrel right shifter,performs addition,normalizes and rounds the result,and adjusts the exponents when necessary. The final 16-bit hexadecimal result is displayed on an external four-digit Hexaboard.

## 2. Architecture / organization diagram

![FP16 Adder Architecture](diagram.png)

The diagram shows the major components of my FP16 adder implementation, including exponent subtraction,mantissa selection ,barrel shifting,addition,normalization and exponent subtraction

## 3. Testing and results

A Self checking system verilog testbench was used to verify the fp16 adder in questa. The testbenches used if else statement to display pass or fail.All five required positive number addition cases passed in simulation. The designeed was also compiled in quartus and tested in DE10-Lite FPGA using hexadecimal keypad.

| Test case | Simulation result | Hardware result |
| --- | --- | --- |
| 3.75 + 5.125 | pass | 4870 |
| 9.5 + 0.5625 | pass | 4908 |
| 1000 + 1049 | pass | 6800 | //assuming 1000 and 1049 are decimal and converted to hexadecimal and calculated hardware result 

## 4. Evidence


The following screenshots provide evidence of the successful Quartus compilation and Questa simulation results.

- [Quartus Compilation](../Screenshots/quartus_compilation.png)
- [Self-Checking Testbench Results](../Screenshots/waveform_result.png)
- [Questa Simulation Waveform](../Screenshots/waveform_simulation.png)


## 5. Brief conclusion

The project successfully met the main requirements by implementing an IEEE 754 half-precision floating-point adder in SystemVerilog on the DE10-Lite FPGA. The design followed the required architecture, and all five required addition test cases passed in Questa simulation. The hardware implementation was also successfully tested using the hexadecimal keypad and HexBoard display. Overall, the project achieved its intended functionality.
