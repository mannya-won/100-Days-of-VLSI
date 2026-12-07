# Day 09 - Full Adder

## Objective

Design and simulate a Full Adder using Verilog.

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|-----|-----|------|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Logic Used

### Sum

```text
SUM = (A XOR B) XOR Cin
```

### Carry Out

```text
Cout = (A AND B) OR ((A XOR B) AND Cin)
```

## Circuit Description

A Full Adder is constructed using:

- Two Half Adders
- One OR Gate

The first Half Adder adds inputs A and B.

The second Half Adder adds the intermediate sum (sum1) and Cin.

The carry outputs from both Half Adders are combined using an OR gate to generate Cout.

## Files

- full_adder.v
- full_adder_tb.v
- CIRCUIT_DIAGRAM.png
- OUTPUT_WAVE.png

## Learning Outcomes

- Learned the difference between Half Adder and Full Adder
- Understood the concepts of Carry In (Cin) and Carry Out (Cout)
- Used internal wires inside a Verilog design module
- Implemented a Full Adder using combinational logic
- Built a Full Adder using two Half Adders and an OR gate
- Tested all 8 possible input combinations
- Verified the design using GTKWave

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)
The waveform verifies the Full Adder truth table successfully.

### Expected Outputs

| A | B | Cin | Sum | Cout |
|---|---|-----|-----|------|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

This diagram shows the implementation of the Full Adder using two Half Adders and one OR gate.