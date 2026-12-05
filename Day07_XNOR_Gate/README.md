# Day 07 - XNOR Gate

## Objective

Design and simulate a 2-input XNOR gate using Verilog.

## Truth Table

| a | b | y |
|---|---|---|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

## Files

- xnor_gate.v
- xnor_gate_tb.v
- OUTPUT_WAVE.png

## Learning Outcomes

- Learned the behavior of an XNOR gate
- Understood that XNOR = NOT(XOR)
- Learned that XNOR acts as an Equality Detector
- Practiced writing Verilog modules independently
- Created and simulated a Verilog testbench
- Verified the output waveform using GTKWave

## Output Waveform

The waveform verifies the XNOR gate truth table successfully.

### Expected Output

| a | b | y |
|---|---|---|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

The output becomes **1 when both inputs are equal** and **0 when the inputs are different**.
