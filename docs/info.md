<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements a simple 8-bit RISC-inspired processor. The processor contains a Program Counter (PC), Instruction ROM, Register File, and an Arithmetic Logic Unit (ALU).

The processor fetches instructions from the internal ROM and executes them sequentially on every clock cycle. The ALU performs arithmetic and logical operations such as ADD, SUB, AND, OR, and XOR. The result of each operation is sent to the output pins (`uo_out`).

The design demonstrates the basic principles of a CPU, including instruction fetch, decode, execute, and output generation.

## How to test

1. Apply a clock signal to the design.
2. Assert the reset signal to initialize the processor.
3. Release the reset signal.
4. Allow the processor to execute instructions stored in the internal ROM.
5. Observe the output pins (`uo_out`) to verify the execution results.
6. Compare the output values with the expected results of the programmed instructions.

The processor automatically executes the predefined instruction sequence after reset.

## External hardware

No external hardware is required.

The design is completely self-contained and uses only the TinyTapeout I/O pins for operation and observation.

