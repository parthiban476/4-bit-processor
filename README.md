
# 4-bit Processor Design and Simulation using Verilog HDL

## Project Overview
This project implements a 4-bit processor using Verilog HDL. The processor is designed with basic arithmetic, logical, memory read and write operations.

## Objectives
- Design a 4-bit Arithmetic Logic Unit (ALU).
- Implement a register file with four registers.
- Design a control unit.
- Implement data memory.
- Integrate all modules into a processor.
- Verify processor functionality using simulation.

## Hardware Description Modules
1. **ALU:** Performs ADD, SUB, AND and OR operations.
2. **Register File:** Contains four 4-bit registers with two read ports and one write port.
3. **Control Unit:** Generates control signals for processor instructions.
4. **Memory:** 16 x 4-bit data memory.
5. **Processor:** Integrates all modules using a finite state machine.

## Instruction Set

| Opcode | Instruction |
|---|---|
| 0001 | ADD |
| 0010 | SUB |
| 0011 | AND |
| 0100 | OR |
| 0101 | LOAD |
| 0110 | STORE |

## Tools Used
- Verilog HDL
- Icarus Verilog 12.0
- GTKWave 3.3.116
- Ubuntu / WSL

## Simulation Instructions

Compile the processor:

```bash
iverilog -o processor_sim rtl/alu.v rtl/register_file.v rtl/control_unit.v rtl/memory.v rtl/processor.v testbench/processor_tb.v
```

Run the simulation:

```bash
vvp processor_sim
```

View waveform:

```bash
gtkwave simulation/processor.vcd
```

## Simulation Results

The integrated processor simulation was successful.

- Final Result = 5
- Done = 1
- R0 = 0
- R1 = 5
- R2 = 5
- R3 = 5
- Memory[2] = 5

## Conclusion

The 4-bit processor was successfully designed and simulated using Verilog HDL. All major modules were integrated and verified through a testbench.

## Future Enhancements
- Add more instructions.
- Increase processor data width.
- Implement FPGA hardware testing.

