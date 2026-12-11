# 8-Bit Arithmetic Logic Unit (ALU) Design Using Verilog HDL

## Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU performs arithmetic and bitwise logical operations based on a 4-bit operation selection signal.

The design is developed and simulated using **Xilinx Vivado**, with a dedicated Verilog testbench to verify the functionality of each operation.

## Features

- 8-bit data input and output.
- 10 arithmetic and logical operations.
- Combinational logic implementation.
- Carry flag generation.
- Zero flag generation.
- Signed overflow detection for addition and subtraction.
- Behavioral simulation using a Verilog testbench.

## ALU Architecture

### Inputs and Outputs

| Signal   | Width | Description                |
| -------- | ----: | -------------------------- |
| A        | 8-bit | First operand              |
| B        | 8-bit | Second operand             |
| ALU_Sel  | 4-bit | Operation selection        |
| Result   | 8-bit | ALU output                 |
| Carry    | 1-bit | Carry / no-borrow flag     |
| Zero     | 1-bit | Indicates zero result      |
| Overflow | 1-bit | Signed arithmetic overflow |

### Supported Operations

| ALU_Sel | Operation | Description         |
| ------- | --------- | ------------------- |
| 0000    | ADD       | A + B               |
| 0001    | SUB       | A - B               |
| 0010    | AND       | Bitwise AND         |
| 0011    | OR        | Bitwise OR          |
| 0100    | XOR       | Bitwise XOR         |
| 0101    | NOT       | Bitwise NOT of A    |
| 0110    | SLL       | Logical shift left  |
| 0111    | SRL       | Logical shift right |
| 1000    | INC       | Increment A         |
| 1001    | DEC       | Decrement A         |

## Design Methodology

The ALU is implemented using combinational logic with an `always @(*)` procedural block and a `case` statement to select the required operation.

A 9-bit intermediate register is used for arithmetic operations to capture carry and borrow information.

The design uses default assignments to avoid unintended latch inference.

## Verification

A Verilog testbench (`alu_tb.v`) is used to verify all supported ALU operations.

The testbench covers:

- Arithmetic operations.
- Bitwise logical operations.
- Shift operations.
- Increment and decrement.
- Carry and zero flag behavior.
- Boundary cases such as 255 + 1 and 0 - 1.

Behavioral simulation is performed using the Xilinx Vivado simulator.

## Tools and Technologies

- **HDL:** Verilog
- **Design and Simulation:** Xilinx Vivado
- **Verification:** Verilog Testbench
- **Version Control:** Git and GitHub

##

```text
```

## Future Enhancements

- Parameterized ALU supporting multiple data widths.
- Extended signed and unsigned arithmetic operations.
- Additional status flags.
- SystemVerilog-based verification.
- Constrained-random testing and functional coverage.
- Integration with a register file and processor datapath.

## Learning Outcomes

Through this project, the following concepts are explored:

- Combinational circuit design using RTL.
- Verilog procedural and continuous assignments.
- Arithmetic and bitwise operations.
- Control signal decoding.
- Functional simulation and debugging.
- RTL synthesis and hardware resource analysis.

---

**Author:** NAVANEETHA KRISHNAN.S
**NIT SILCHAR**

**Domain:** Digital Design | RTL Design | Verilog HDL

**Tools:** Xilinx Vivado | Git | GitHub
