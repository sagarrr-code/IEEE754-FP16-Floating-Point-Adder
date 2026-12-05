# CSE 3341 — Term Project

## IEEE 754 Half-Precision Floating-Point Adder

**Fall 2026 · Individual Project · 100 points**  
**Early submission bonus: +20 points**

| Milestone | Deadline | Requirement |
| --- | --- | --- |
| **Early submission** | **Monday, November 30, 2026 — during class** | Push your completed work to GitHub **and** successfully demonstrate it live during class to earn **20 bonus points**. |
| **Final submission and demonstration** | **Tuesday, December 1, 2026 — during TA office hours** | Push your completed work to GitHub and complete your **mandatory live demonstration and code defense** during TA office hours. |

> **A GitHub push alone does not satisfy the project requirement. The live FPGA demonstration and code defense are mandatory.**

## 1. Purpose

Design, implement, and test an **IEEE 754 half-precision (16-bit) floating-point adder** in **SystemVerilog** on the **DE10-Lite FPGA**. Integrate the CSE **4 × 4 HEX KeyPad** for entering operands and the **HexBoard** for displaying the operands and result.

This project builds on the SystemVerilog, digital design, simulation, and FPGA implementation skills developed throughout the semester.

**You must follow the architecture requirements and instructions covered in class to receive full credit.**

## 2. Project requirements

1. Implement **floating-point addition only**. Subtraction is **not** required.
2. Use the **IEEE 754 half-precision (16-bit)** floating-point representation for both operands and the result.
3. Enter operand **A** and operand **B** using the **4 × 4 HEX KeyPad**. Each operand must be entered as **four hexadecimal digits** representing its complete 16-bit half-precision encoding. Do not enter values as decimal numbers.
4. Use the HexBoard controls as follows:
   - **Key 2:** Accept/store operand **A**.
   - **Key 3:** Accept/store operand **B**.
   - **Key 4:** Perform addition and produce the result **R**.
5. Display **A** and **B** as four-digit hexadecimal IEEE 754 half-precision values on the **HexBoard** when entered. Display **R** in the same format when computed.
6. The required test cases use **positive operands and positive results only**.
7. The design must run on the physical **DE10-Lite with the KeyPad and HexBoard**.
8. **Follow the architecture requirements and instructions exactly presented in class for full credit.** 

## 3. Required test cases

At a minimum, demonstrate the following **decimal-value** additions. The values must be entered and displayed as **IEEE 754 half-precision hexadecimal encodings**.

| Test | Operand A (decimal) | Operation | Operand B (decimal) |
| :---: | ---: | :---: | ---: |
| 1 | 3.75 | + | 5.125 |
| 2 | 9.5 | + | 0.5625 |
| 3 | 6.25 | + | 3.375 |
| 4 | 15.5 | + | 1.125 |
| 5 | 7.75 | + | 2.35 |

## 4. Required testbench

Write and submit a **self-checking SystemVerilog testbench** for your adder. It must exercise the required positive-number test cases and report whether the computed results match the expected half-precision results.

Include the testbench source file(s) and **simulation evidence** in your GitHub submission. Additional testbench instructions will be provided in class.

## 5. Required GitHub repository structure

Place each type of deliverable in the appropriate directory:

```text
CSE3341-5357-Fall2026-TermProject/
├── README.md                 # Assignment instructions
├── .gitignore
├── src/                      # SystemVerilog design source files
├── tb/                       # Self-checking SystemVerilog testbench
├── quartus/                  # Complete, reproducible Quartus project files
├── screenshots/              # Simulation, compilation, and FPGA evidence
└── docs/
    └── REPORT.md             # Short report; link/include your architecture diagram
```

**Repository requirements:**

- Push **all SystemVerilog design files** into `src/` and **all testbench files** into `tb/`.
- Commit the Quartus project files required to **open and compile the project on another machine**, including any necessary project settings, constraints, and supporting source files. Do not depend on absolute paths or missing local files.
- Add screenshots/photos that document **simulation results, successful Quartus compilation, and the working hardware demonstration** to `screenshots/`.
- Complete `docs/REPORT.md` and include your **architecture/organization diagram** in `docs/`.
- Keep files organized. Generated cache folders and temporary files should not be committed.
- **Submit by pushing your work to your assigned GitHub repository.** Do **not** submit a ZIP file or upload the project through Canvas.

Verify that your latest code, testbench, report, and screenshots are visible on GitHub **before** your demonstration.

## 6. Short report

Complete the provided [`docs/REPORT.md`](docs/REPORT.md). Keep the report concise. It must contain:

1. A brief project description and implementation summary.
2. An **architecture/organization diagram** showing the major components of **your implementation**.
3. A summary of simulation and hardware test results.
4. References to relevant screenshots in `screenshots/`.

## 7. Mandatory live demonstration and code defense

Each student must demonstrate a working implementation **in person on the DE10-Lite**, using the KeyPad and HexBoard. Be prepared to:

- Enter the operands, perform addition, and show the result on the hardware.
- Demonstrate the required positive-number test cases and any additional cases requested.
- Explain and defend your SystemVerilog implementation and the architecture requirements covered in class.
- Answer questions about your source code, simulation, and design decisions.

**A video or screenshots are not a substitute for the mandatory live demonstration.** Failure to demonstrate and defend the project will prevent full credit, even if code has been pushed to GitHub.

### Early submission bonus: +20 points

Earn **20 additional points** only by satisfying **both** conditions **during class on Monday, November 30, 2026**:

1. Your **complete project** is pushed to GitHub.
2. You **successfully demonstrate the working project live** and can defend your implementation.

The regular project deadline is **Tuesday, December 1, 2026, during TA office hours**.

### Idea of your own: +20 points

Earn **20 additional points** by implementing an idea of your own that makes the floating point calculator better. 
The idea must be approved by the instructor in advance.

---

**Questions:** Contact the TA or instructor before the deadline. Architecture and detailed testbench expectations will be addressed **in class**.
