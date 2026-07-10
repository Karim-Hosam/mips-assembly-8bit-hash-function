# 8-Bit Hash Function in MIPS Assembly

A custom 8-bit hashing algorithm implemented entirely in MIPS Assembly, built for the **Computer Organization (CSE212s)** course at Ain Shams University — Faculty of Engineering.

The algorithm combines byte-wise XOR mixing with a polynomial substitution function, following a per-student personalized specification (unique polynomial and initial vector). The implementation uses **only base MIPS instructions** — no pseudo-instructions or extended instruction formats — as required by the assignment.

> 📅 Originally completed December 2024 (CSE212s, Junior Year) — uploaded to GitHub retroactively.

## Overview

Given a numeric input, the program:

1. Splits the input into four conceptual 8-bit sections.
2. Processes each byte sequentially through a round function:
   - XORs the byte with the result of the previous round (the first round XORs against an **Initial Vector**).
   - Substitutes the XOR result through a polynomial function `F(x)`.
3. Returns the final round's output as the 8-bit hash.

This structure is a simplified Feedback-based hashing scheme — each byte's contribution depends on the output of the byte processed before it, so the final hash reflects the entire input, not just its last byte.

## How It Works

### 1. Input Handling
The program reads a single numeric argument passed via MARS' `pa` (program arguments) option, converts it from its ASCII representation to its decimal value, and feeds it into the hashing loop.

### 2. The Round Function
For each of the 4 rounds:

```
x = IV ⊕ byte          (round 1 uses the Initial Vector; later rounds use the previous round's output)
F(x) = -221·x² + 53·x − 106   (mod 256)
```

The polynomial coefficients and the Initial Vector are personalized per student, derived from the student's Faculty ID as specified in the assignment.

### 3. Output
The final round's result is:
- Stored in memory at address `0x10010000`
- Returned in register `$v0`
- Also stored in register `$s0`

This satisfies both the assignment's functional requirement (correct hash value) and its MIPS calling-convention requirement (`hash_fn` returns its result through the standard return-value register).

## Technical Constraints

This implementation intentionally avoids MIPS pseudo-instructions (e.g. `blt`, `li`, `move`), since the assignment enforces this as a hard grading requirement — using one results in an automatic assembly failure. All arithmetic (including multiplication, done via repeated shift-and-subtract, and squaring, done via repeated addition) is built from base instructions only.

## Getting Started

### Prerequisites
- [MARS MIPS Simulator](http://courses.missouristate.edu/kenvollmar/mars/) (Missouri State University)

### Running the Program
1. Open `2201405.asm` in MARS.
2. Assemble the program.
3. Under **Run → Program Arguments (pa)**, enter a single numeric input.
4. Run the program.
5. The resulting 8-bit hash will be visible in:
   - Memory address `0x10010000` (Data Segment view)
   - Register `$v0` / `$s0` (Registers view)

## Project Structure

```
.
├── 2201405.asm    # Hash function implementation (named per assignment convention: Faculty ID)
└── README.md      # This file
```

## Technologies

- MIPS Assembly (base instruction set only)
- MARS IDE (MIPS Assembler and Runtime Simulator)

## Course Context

- **Course:** CSE212s — Computer Organization
- **Institution:** Faculty of Engineering, Ain Shams University
- **Term:** Fall 2024 (Junior Year)
- **Assignment Type:** Individual summative programming assignment

## Author

Karim Hosam Ahmed — [GitHub](https://github.com/Karim-Hosam) · [LinkedIn](https://www.linkedin.com/in/karim-hosam)
