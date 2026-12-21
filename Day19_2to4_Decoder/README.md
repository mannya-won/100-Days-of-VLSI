# Day 19 - 2:4 Decoder

## Objective

Design and simulate a 2:4 Decoder using Verilog and verify its functionality using Icarus Verilog and GTKWave.

## Truth Table

| a1 | a0 | y0 | y1 | y2 | y3 |
|----|----|----|----|----|----|
| 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 |

## Logic Used

A 2:4 Decoder is a combinational circuit that converts a 2-bit binary input into four output signals.

For each input combination, exactly one output becomes HIGH while the remaining outputs stay LOW.

This is known as one-hot output encoding.

### Selection Logic

- a1a0 = 00 → y0 = 1
- a1a0 = 01 → y1 = 1
- a1a0 = 10 → y2 = 1
- a1a0 = 11 → y3 = 1

### Boolean Expressions

```verilog
assign y0 = ~a1 & ~a0;
assign y1 = ~a1 & a0;
assign y2 = a1 & ~a0;
assign y3 = a1 & a0;
```

Each output is generated using the appropriate combination of AND and NOT operations.

## Circuit Description

A 2:4 Decoder consists of:

- Two binary inputs (a1, a0)
- Four outputs (y0, y1, y2, y3)

The decoder identifies the binary input combination and activates the corresponding output.

The circuit can be implemented using:

- Two NOT gates
- Four AND gates

The NOT gates generate the complemented input signals, while the AND gates generate the four output combinations.

Unlike a Demultiplexer, a basic Decoder does not require a separate data input.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module decoder_2to4(
    input a1,
    input a0,
    output y0,
    output y1,
    output y2,
    output y3
);

assign y0 = ~a1 & ~a0;
assign y1 = ~a1 & a0;
assign y2 = a1 & ~a0;
assign y3 = a1 & a0;

endmodule
```

## Testbench Code

```verilog
module decoder_2to4_tb;

reg a1;
reg a0;

wire y0;
wire y1;
wire y2;
wire y3;

decoder_2to4 uut(
    .a1(a1),
    .a0(a0),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin

    $dumpfile("decoder_2to4.vcd");
    $dumpvars(0, decoder_2to4_tb);

    a1=0; a0=0;
    #10;

    a1=0; a0=1;
    #10;

    a1=1; a0=0;
    #10;

    a1=1; a0=1;
    #10;

    $finish;

end

endmodule
```

## Testbench Strategy

The 2:4 Decoder has two binary inputs.

Therefore, the total number of possible input combinations is:

2² = 4

All four possible input combinations were included in the testbench.

### Test Case 1: a1a0 = 00

Expected outputs:

- y0 = 1
- y1 = 0
- y2 = 0
- y3 = 0

### Test Case 2: a1a0 = 01

Expected outputs:

- y0 = 0
- y1 = 1
- y2 = 0
- y3 = 0

### Test Case 3: a1a0 = 10

Expected outputs:

- y0 = 0
- y1 = 0
- y2 = 1
- y3 = 0

### Test Case 4: a1a0 = 11

Expected outputs:

- y0 = 0
- y1 = 0
- y2 = 0
- y3 = 1

The testbench provides exhaustive input-combination coverage for the binary inputs of the 2:4 Decoder.

## Simulation Results

The design is tested using Icarus Verilog, and the output waveforms are analyzed using GTKWave.


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)


### Expected Observations

- When a1a0 = 00, y0 becomes HIGH.
- When a1a0 = 01, y1 becomes HIGH.
- When a1a0 = 10, y2 becomes HIGH.
- When a1a0 = 11, y3 becomes HIGH.
- Only one output should be HIGH for each input combination.

The simulation is considered successful when the observed waveforms match the expected truth table.

## Learning Outcomes

- Understood the working principle of a 2:4 Decoder.
- Learned how two binary inputs control four outputs.
- Understood the concept of one-hot output encoding.
- Derived Boolean expressions from the truth table.
- Implemented a 2:4 Decoder using Verilog.
- Learned how AND and NOT gates are combined to implement decoder logic.
- Understood the difference between a Decoder and a Demultiplexer.
- Practiced writing Verilog design and testbench modules independently.
- Developed a testbench covering all four input combinations.
- Strengthened understanding of combinational logic and binary decoding.