# Day 22 - 2:1 Encoder with Validity Detection

## Objective

Design and simulate a 2:1 Binary Encoder using Verilog, with an additional validity detection output.

Verify the functionality using Icarus Verilog and GTKWave.

## Introduction

A binary encoder is a combinational circuit that converts information from multiple input lines into a smaller binary code.

A basic 2:1 Encoder has:

- Two inputs: i0, i1
- One encoded output: y

For valid operation, exactly one input should be HIGH at a time.

In this project, an additional output named `valid` is introduced to detect whether the input combination satisfies this requirement.

## Truth Table

| i1 | i0 | y | valid | Status |
|----|----|---|-------|---------|
| 0 | 0 | 0 | 0 | Invalid |
| 0 | 1 | 0 | 1 | Valid |
| 1 | 0 | 1 | 1 | Valid |
| 1 | 1 | 1 | 0 | Invalid |

## Logic Used

### Encoder Logic

The encoded output follows input i1.

```verilog
assign y = i1;
```

When i0 is active, the encoded output is 0.

When i1 is active, the encoded output is 1.

### Validity Detection

The validity output becomes HIGH only when exactly one input is HIGH.

This condition can be detected using an XOR operation.

```verilog
assign valid = i1 ^ i0;
```

- When i1 and i0 are different, valid = 1.
- When i1 and i0 are equal, valid = 0.

For invalid input combinations, the output y still follows i1, but it should not be treated as a valid encoded result.

## Circuit Description

The circuit consists of:

- Two binary inputs (i0, i1)
- One encoded output (y)
- One validity output (valid)

The encoded output y is directly connected to i1.

An XOR gate receives inputs i1 and i0 and generates the validity signal.

The validity output indicates whether exactly one input is active.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module encoder_2to1(
    input i1,
    input i0,
    output valid,
    output y
);

assign y = i1;
assign valid = i1 ^ i0;

endmodule
```

## Testbench Code

```verilog
module encoder_2to1_tb;

reg i1;
reg i0;

wire valid;
wire y;

encoder_2to1 uut(
    .i1(i1),
    .i0(i0),
    .valid(valid),
    .y(y)
);

initial begin

    $dumpfile("encoder_2to1.vcd");
    $dumpvars(0, encoder_2to1_tb);

    i1=0; i0=0;
    #10;

    i1=0; i0=1;
    #10;

    i1=1; i0=0;
    #10;

    i1=1; i0=1;
    #10;

    $finish;

end

endmodule
```

## Testbench Strategy

The 2:1 Encoder has two binary inputs.

Therefore, the total number of possible input combinations is:

2² = 4

All four combinations were tested.

### Valid Input Cases

- i1i0 = 01
- i1i0 = 10

For these cases, valid = 1.

### Invalid Input Cases

- i1i0 = 00
- i1i0 = 11

For these cases, valid = 0.

Testing both valid and invalid input combinations allows us to verify the encoding behavior and the validity detection logic.

## Simulation Results

The design was compiled and simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)


### Expected and Observed Output Sequences

For the test cases 00, 01, 10, and 11:

**Encoded output (y):**

0 → 0 → 1 → 1

**Validity output (valid):**

0 → 1 → 1 → 0

The observed waveform matches the expected truth table.

The validity signal correctly identifies the two valid one-hot input combinations.

## Learning Outcomes

- Understood the working principle of a 2:1 Binary Encoder.
- Learned the difference between encoding and decoding.
- Understood the one-hot input requirement of a basic encoder.
- Implemented binary encoding using Verilog.
- Learned how to detect invalid input combinations.
- Used an XOR gate to generate a validity signal.
- Practiced designing a circuit with multiple outputs.
- Tested all four possible input combinations.
- Verified the output waveform using GTKWave.
- Improved understanding of combinational logic and input validation.