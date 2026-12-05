# traffic-light-fsm-synthesis-analysis
RTL-to-hardware study of a Moore FSM traffic light controller, focusing on Verilog coding styles, FSM state encoding, synthesis, and hardware inference.
# RTL-to-Hardware: Moore FSM Traffic Light Controller

A Verilog RTL study investigating how different FSM coding styles, state encodings, and output implementations are interpreted during synthesis and mapped into sequential and combinational hardware.

## Project Objective

The traffic light controller is used as a simple benchmark to study the relationship between:

**Verilog RTL → Synthesis → Hardware Inference**

The project focuses on understanding when synthesis tools infer:

- Flip-flops
- Combinational logic
- Output registers
- Different FSM state encodings

## Key Concepts

- Moore Finite State Machine
- Verilog RTL
- Sequential Logic
- Combinational Logic
- Flip-Flop Inference
- FSM State Encoding
- Binary Encoding
- One-Hot Encoding
- Gray Encoding
- RTL Synthesis
- FPGA Resource Utilization

## Tools

- Verilog HDL
- Xilinx Vivado
- RTL Simulation

## Planned Experiments

1. Standard two-process Moore FSM
2. Single-process FSM
3. Registered vs combinational outputs
4. Binary state encoding
5. One-hot state encoding
6. Gray state encoding
7. Synthesis resource comparison
8. RTL inference examples

## Reference

NPTEL – Hardware Modeling Using Verilog, IIT Kharagpur


