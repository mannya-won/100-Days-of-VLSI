# Day 20 - 3:8 Decoder

## Objective

Design and simulate a 3:8 Decoder using Verilog and verify its functionality using Icarus Verilog and GTKWave.

## Truth Table

| a2 | a1 | a0 | y0 | y1 | y2 | y3 | y4 | y5 | y6 | y7 |
|----|----|----|----|----|----|----|----|----|----|----|
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

## Logic Used

A 3:8 Decoder is a combinational circuit that converts a 3-bit binary input into eight output signals.

For each input combination, exactly one output becomes HIGH while the remaining outputs stay LOW.

This is known as one-hot output encoding.

### Selection Logic

- a2a1a0 = 000 → y0 = 1
- a2a1a0 = 001 → y1 = 1
- a2a1a0 = 010 → y2 = 1
- a2a1a0 = 011 → y3 = 1
- a2a1a0 = 100 → y4 = 1
- a2a1a0 = 101 → y5 = 1
- a2a1a0 = 110 → y6 = 1
- a2a1a0 = 111 → y7 = 1

### Boolean Expressions

```verilog
assign y0 = ~a2 & ~a1 & ~a0;
assign y1 = ~a2 & ~a1 & a0;
assign y2 = ~a2 & a1 & ~a0;
assign y3 = ~a2 & a1 & a0;
assign y4 = a2 & ~a1 & ~a0;
assign y5 = a2 & ~a1 & a0;
assign y6 = a2 & a1 & ~a0;
assign y7 = a2 & a1 & a0;
```

Each output is generated using the appropriate combination of AND and NOT operations.

## Circuit Description

A 3:8 Decoder consists of:

- Three binary inputs (a2, a1, a0)
- Eight outputs (y0 to y7)

The decoder identifies the binary input combination and activates the corresponding output.

The circuit can be implemented using:

- Three NOT gates
- Eight 3-input AND gates

The NOT gates generate the complemented input signals, while the AND gates implement the eight unique input combinations.

Unlike a Demultiplexer, a basic Decoder does not require a separate data input.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module decoder_3to8(
    input a2,
    input a1,
    input a0,
    output y0,
    output y1,
    output y2,
    output y3,
    output y4,
    output y5,
    output y6,
    output y7
);

assign y0 = ~a2 & ~a1 & ~a0;
assign y1 = ~a2 & ~a1 & a0;
assign y2 = ~a2 & a1 & ~a0;
assign y3 = ~a2 & a1 & a0;
assign y4 = a2 & ~a1 & ~a0;
assign y5 = a2 & ~a1 & a0;
assign y6 = a2 & a1 & ~a0;
assign y7 = a2 & a1 & a0;

endmodule
```

## Testbench Code

```verilog
module decoder_3to8_tb;

reg a2;
reg a1;
reg a0;

wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;

decoder_3to8 uut(
    .a2(a2),
    .a1(a1),
    .a0(a0),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3),
    .y4(y4),
    .y5(y5),
    .y6(y6),
    .y7(y7)
);

initial begin

    $dumpfile("decoder_3to8.vcd");
    $dumpvars(0, decoder_3to8_tb);

    a2=0; a1=0; a0=0;
    #10;

    a2=0; a1=0; a0=1;
    #10;

    a2=0; a1=1; a0=0;
    #10;

    a2=0; a1=1; a0=1;
    #10;

    a2=1; a1=0; a0=0;
    #10;

    a2=1; a1=0; a0=1;
    #10;

    a2=1; a1=1; a0=0;
    #10;

    a2=1; a1=1; a0=1;
    #10;

    $finish;

end

endmodule
```


## Testbench Strategy

The 3:8 Decoder has three binary inputs.

Therefore, the total number of possible input combinations is:

2³ = 8

All eight possible binary input combinations were included in the testbench.

Each test case verifies that the corresponding output becomes HIGH while the remaining seven outputs stay LOW.

This provides exhaustive input-combination coverage for the binary inputs of the 3:8 Decoder.

## Simulation Results

The design was compiled and simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

### Observations

- When a2a1a0 = 000, y0 becomes HIGH.
- When a2a1a0 = 001, y1 becomes HIGH.
- When a2a1a0 = 010, y2 becomes HIGH.
- When a2a1a0 = 011, y3 becomes HIGH.
- When a2a1a0 = 100, y4 becomes HIGH.
- When a2a1a0 = 101, y5 becomes HIGH.
- When a2a1a0 = 110, y6 becomes HIGH.
- When a2a1a0 = 111, y7 becomes HIGH.

The observed output waveform matches the expected truth table.

## Learning Outcomes

- Understood the working principle of a 3:8 Decoder.
- Learned how three binary inputs control eight outputs.
- Understood the concept of one-hot output encoding.
- Derived Boolean expressions from the truth table.
- Implemented a 3:8 Decoder using Verilog.
- Learned how AND and NOT gates are combined to implement decoder logic.
- Understood the difference between a Decoder and a Demultiplexer.
- Practiced writing Verilog design and testbench modules independently.
- Developed a testbench covering all eight input combinations.
- Verified the output waveform using GTKWave.
- Strengthened understanding of combinational logic and binary decoding.