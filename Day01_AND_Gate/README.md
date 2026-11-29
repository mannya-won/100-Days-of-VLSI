# Day 01 - AND Gate

## Objective
Design and simulate a 2-input AND gate using Verilog.

## Truth Table

| a | b | y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

## Output Waveform
The waveform obtained from GTKWave verified the AND gate truth table successfully.

- 0 AND 0 = 0
- 0 AND 1 = 0
- 1 AND 0 = 0
- 1 AND 1 = 1

## Files
- and_gate.v
- and_gate_tb.v
- OUTPUT_WAVE.png

## Learning Outcomes
- Basic Verilog module structure
- Input and output declaration
- Continuous assignment using assign
- Testbench creation
- Simulation using Icarus Verilog
- Waveform analysis using GTKWave