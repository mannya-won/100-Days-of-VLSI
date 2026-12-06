# Day 08 - Half Adder

## Objective

Design and simulate a Half Adder using Verilog.

## Truth Table

| A | B | SUM | CARRY |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## Logic Used

SUM = A XOR B

CARRY = A AND B

## Files

- half_adder.v
- half_adder_tb.v
- CIRCUIT_DIAGRAM.png
- OUTPUT_WAVE.png

## Learning Outcomes

- Learned binary addition
- Designed a Half Adder circuit
- Understood SUM and CARRY outputs
- Reused XOR and AND gates to build a larger circuit
- Verified the circuit using GTKWave

## Output Waveform

The waveform verifies the Half Adder truth table successfully.

## Circuit Diagram

The Half Adder is implemented using:

- XOR gate for SUM output
- AND gate for CARRY output

See the circuit diagram in `CIRCUIT_DIAGRAM.drawio.png`.