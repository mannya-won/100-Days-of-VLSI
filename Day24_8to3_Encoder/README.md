# Day 24 - 8:3 Encoder with Validity Detection

## Objective

Design and simulate an 8:3 Binary Encoder using Verilog with an additional validity detection output.

Verify the functionality using Icarus Verilog and GTKWave.

Explore automated testbench generation using an 8-bit input vector and a `for` loop.

## Introduction

An 8:3 Binary Encoder is a combinational circuit that converts eight input lines into a 3-bit binary output.

The circuit has:

- Eight inputs: i0 to i7
- Three encoded outputs: y2, y1, y0
- One validity output: valid

For valid encoding, exactly one input must be HIGH at a time.

This is called a one-hot input condition.

The additional `valid` output identifies whether the input combination satisfies this requirement.

## Valid Input Truth Table

| Active Input | Input Pattern (i7...i0) | y2 | y1 | y0 | valid |
|---|---|---|---|---|---|
| i0 | 00000001 | 0 | 0 | 0 | 1 |
| i1 | 00000010 | 0 | 0 | 1 | 1 |
| i2 | 00000100 | 0 | 1 | 0 | 1 |
| i3 | 00001000 | 0 | 1 | 1 | 1 |
| i4 | 00010000 | 1 | 0 | 0 | 1 |
| i5 | 00100000 | 1 | 0 | 1 | 1 |
| i6 | 01000000 | 1 | 1 | 0 | 1 |
| i7 | 10000000 | 1 | 1 | 1 | 1 |

For all other input combinations, `valid = 0`.

The encoded outputs may still contain binary values for invalid inputs, but those values should not be treated as valid encoded results.

## Logic Used

### Encoder Logic

The three encoded outputs are generated using OR operations.

```verilog
assign y2 = i4 | i5 | i6 | i7;
assign y1 = i2 | i3 | i6 | i7;
assign y0 = i1 | i3 | i5 | i7;
```

For valid one-hot inputs, the output represents the binary index of the active input.

### Validity Detection

The validity output becomes HIGH only when exactly one of the eight inputs is HIGH.

Two conditions are required:

1. At least one input must be HIGH.
2. Two or more inputs must not be HIGH simultaneously.

### Detecting At Least One HIGH Input

```verilog
assign any_high = i0 | i1 | i2 | i3 | i4 | i5 | i6 | i7;
```

### Detecting Multiple HIGH Inputs

The inputs are divided into two groups.

Group 1: i0, i1, i2, i3

Group 2: i4, i5, i6, i7

Multiple HIGH inputs are detected by checking:

- Whether two or more inputs are HIGH in Group 1.
- Whether two or more inputs are HIGH in Group 2.
- Whether at least one input is HIGH in both groups.

```verilog
assign multiple_group1 = (i0 & i1) | (i0 & i2) | (i0 & i3) |
                         (i1 & i2) | (i1 & i3) | (i2 & i3);

assign multiple_group2 = (i4 & i5) | (i4 & i6) | (i4 & i7) |
                         (i5 & i6) | (i5 & i7) | (i6 & i7);

assign both_groups_high = (i0 | i1 | i2 | i3) &
                          (i4 | i5 | i6 | i7);

assign multiple_high = both_groups_high |
                       multiple_group1 |
                       multiple_group2;
```

### Final Validity Expression

```verilog
assign valid = any_high & ~multiple_high;
```

The `valid` signal becomes 1 only when exactly one input is HIGH.

## Circuit Description

The circuit consists of:

- Eight binary inputs
- Three encoded outputs
- One validity output

The encoder logic uses OR gates to generate the 3-bit binary output.

The validity detection circuit uses AND, OR, and NOT operations to determine whether the input satisfies the one-hot condition.

Internal wires are used to connect the different validity-checking conditions.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)


## Verilog Design Code

```verilog
module encoder_8to3(
    input i7,
    input i6,
    input i5,
    input i4,
    input i3,
    input i2,
    input i1,
    input i0,
    output y2,
    output y1,
    output y0,
    output valid
);

wire any_high;
wire multiple_group1;
wire multiple_group2;
wire both_groups_high;
wire multiple_high;

assign y2 = i4 | i5 | i6 | i7;
assign y1 = i2 | i3 | i6 | i7;
assign y0 = i1 | i3 | i5 | i7;

assign any_high = i0 | i1 | i2 | i3 | i4 | i5 | i6 | i7;

assign both_groups_high = (i0 | i1 | i2 | i3) &
                          (i4 | i5 | i6 | i7);

assign multiple_group1 = (i0 & i1) | (i0 & i2) | (i0 & i3) |
                         (i1 & i2) | (i1 & i3) | (i2 & i3);

assign multiple_group2 = (i4 & i5) | (i4 & i6) | (i4 & i7) |
                         (i5 & i6) | (i5 & i7) | (i6 & i7);

assign multiple_high = both_groups_high |
                       multiple_group1 |
                       multiple_group2;

assign valid = any_high & (~multiple_high);

endmodule
```

## Testbench Code

```verilog
module encoder_8to3_tb;

reg [7:0] input_vector;

wire y2, y1, y0, valid;

integer i;

encoder_8to3 uut(
    .i7(input_vector[7]),
    .i6(input_vector[6]),
    .i5(input_vector[5]),
    .i4(input_vector[4]),
    .i3(input_vector[3]),
    .i2(input_vector[2]),
    .i1(input_vector[1]),
    .i0(input_vector[0]),
    .y2(y2),
    .y1(y1),
    .y0(y0),
    .valid(valid)
);

initial begin

    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, encoder_8to3_tb);

    for (i = 0; i < 256; i = i + 1) begin
        input_vector = i;
        #10;
    end

    $finish;

end

endmodule
```


## Testbench Strategy

The 8:3 Encoder has eight binary inputs.

Therefore, the total number of possible input combinations is:

2⁸ = 256

Instead of manually writing 256 test cases, a `for` loop is used to generate all possible combinations automatically.

### Input Vector

```verilog
reg [7:0] input_vector;
```

The input vector groups the eight input bits into a single 8-bit signal.

Each bit is connected to its corresponding encoder input.

### For Loop

```verilog
for (i = 0; i < 256; i = i + 1) begin
    input_vector = i;
    #10;
end
```

The loop:

1. Starts with input value 0.
2. Applies the corresponding 8-bit binary combination.
3. Advances the simulation by 10 time units.
4. Increments the loop counter.
5. Continues until input value 255.

This provides exhaustive input-combination coverage for the binary inputs of the encoder.

## Expected Validity Results

The validity output should become HIGH only for the following input values:

| Decimal Value | Binary Input |
|---|---|
| 1 | 00000001 |
| 2 | 00000010 |
| 4 | 00000100 |
| 8 | 00001000 |
| 16 | 00010000 |
| 32 | 00100000 |
| 64 | 01000000 |
| 128 | 10000000 |

For all other input combinations, `valid = 0`.

## Simulation Results

The design was compiled and simulated using Icarus Verilog, and the output waveform was viewed using GTKWave.

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

### Observations

- The input vector progresses through all 256 binary combinations.
- The encoded outputs change according to the applied inputs.
- The validity signal produces HIGH pulses corresponding to one-hot input combinations.
- The waveform is consistent with the expected encoder and validity-detection behavior.

The testbench applies all 256 input combinations. Individual output values can be inspected in GTKWave for detailed verification.

## Learning Outcomes

- Understood the working principle of an 8:3 Binary Encoder.
- Learned how eight input lines are encoded into three binary output bits.
- Understood the one-hot input requirement.
- Derived Boolean expressions for the encoded outputs.
- Implemented validity detection using combinational logic.
- Learned how to detect multiple HIGH inputs using grouped Boolean expressions.
- Used internal wires to connect different logic conditions.
- Learned the concept of an 8-bit vector in Verilog.
- Understood how individual vector bits connect to module input ports.
- Learned how to use a `for` loop in a Verilog testbench.
- Generated all 256 input combinations automatically.
- Practiced waveform analysis using GTKWave.
- Strengthened understanding of combinational circuit design and simulation.