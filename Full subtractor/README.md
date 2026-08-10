# Full Subtractor using Verilog

## Project Description

A Full Subtractor is a combinational logic circuit that performs subtraction of three binary bits:
- A (Minuend)
- B (Subtrahend)
- Bin (Borrow Input)

It produces two outputs:
- Difference (D)
- Borrow Out (Bout)

This project implements a Full Subtractor in Verilog HDL and verifies its functionality using a testbench.

---

## Truth Table

| A | B | Bin | Difference | Borrow |
|---|---|-----|------------|--------|
|0|0|0|0|0|
|0|0|1|1|1|
|0|1|0|1|1|
|0|1|1|0|1|
|1|0|0|1|0|
|1|0|1|0|0|
|1|1|0|0|0|
|1|1|1|1|1|

---

## Logic Equations

Difference = A ^ B ^ Bin

Borrow = (~A & B) | (~A & Bin) | (B & Bin)

---

## Files

- `full_subtractor.v` - Verilog design
- `full_subtractor_tb.v` - Testbench
- `output.txt` - Simulation output
- `README.md` - Project documentation

---

## Software Used

- Xilinx Vivado / ModelSim / Icarus Verilog

---

## How to Run

Compile:

```
iverilog full_subtractor.v full_subtractor_tb.v
```

Run:

```
vvp a.out
```

---

## Expected Output

```
A B Bin | Difference Borrow
0 0 0   |     0        0
0 0 1   |     1        1
0 1 0   |     1        1
0 1 1   |     0        1
1 0 0   |     1        0
1 0 1   |     0        0
1 1 0   |     0        0
1 1 1   |     1        1
```