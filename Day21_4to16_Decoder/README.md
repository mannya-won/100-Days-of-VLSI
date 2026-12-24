# Day 21 - 4:16 Decoder

## Objective

Design and simulate a 4:16 Decoder using Verilog through two different implementation methods:

1. Dataflow Modeling
2. Hierarchical Design

Verify the functionality of both implementations using Icarus Verilog and GTKWave.

## Introduction

A 4:16 Decoder is a combinational circuit that converts a 4-bit binary input into sixteen output signals.

For every valid binary input combination, exactly one output becomes HIGH while the remaining outputs stay LOW.

This is known as one-hot output encoding.

The decoder has:

- 4 binary inputs: a3, a2, a1, a0
- 16 outputs: y0 to y15
- 16 possible input combinations

## Truth Table

| a3 | a2 | a1 | a0 | Active Output |
|----|----|----|----|---------------|
| 0 | 0 | 0 | 0 | y0 |
| 0 | 0 | 0 | 1 | y1 |
| 0 | 0 | 1 | 0 | y2 |
| 0 | 0 | 1 | 1 | y3 |
| 0 | 1 | 0 | 0 | y4 |
| 0 | 1 | 0 | 1 | y5 |
| 0 | 1 | 1 | 0 | y6 |
| 0 | 1 | 1 | 1 | y7 |
| 1 | 0 | 0 | 0 | y8 |
| 1 | 0 | 0 | 1 | y9 |
| 1 | 0 | 1 | 0 | y10 |
| 1 | 0 | 1 | 1 | y11 |
| 1 | 1 | 0 | 0 | y12 |
| 1 | 1 | 0 | 1 | y13 |
| 1 | 1 | 1 | 0 | y14 |
| 1 | 1 | 1 | 1 | y15 |

Only the selected output becomes HIGH for each input combination.

## Circuit Diagram

The circuit diagram represents the logic of the 4:16 Decoder.

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Method 1: Dataflow Modeling

### Description

In dataflow modeling, the decoder is implemented directly using Boolean expressions.

Each output is generated using AND and NOT operations on the four input signals.

### Boolean Expressions

```verilog
assign y0 = ~a3 & ~a2 & ~a1 & ~a0;
assign y1 = ~a3 & ~a2 & ~a1 & a0;
assign y2 = ~a3 & ~a2 & a1 & ~a0;
assign y3 = ~a3 & ~a2 & a1 & a0;
assign y4 = ~a3 & a2 & ~a1 & ~a0;
assign y5 = ~a3 & a2 & ~a1 & a0;
assign y6 = ~a3 & a2 & a1 & ~a0;
assign y7 = ~a3 & a2 & a1 & a0;
assign y8 = a3 & ~a2 & ~a1 & ~a0;
assign y9 = a3 & ~a2 & ~a1 & a0;
assign y10 = a3 & ~a2 & a1 & ~a0;
assign y11 = a3 & ~a2 & a1 & a0;
assign y12 = a3 & a2 & ~a1 & ~a0;
assign y13 = a3 & a2 & ~a1 & a0;
assign y14 = a3 & a2 & a1 & ~a0;
assign y15 = a3 & a2 & a1 & a0;
```

### Verilog Design Code

```verilog
module decoder_4to16_dataflow(
    input a3,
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
    output y7,
    output y8,
    output y9,
    output y10,
    output y11,
    output y12,
    output y13,
    output y14,
    output y15
);

assign y0 = ~a3 & ~a2 & ~a1 & ~a0;
assign y1 = ~a3 & ~a2 & ~a1 & a0;
assign y2 = ~a3 & ~a2 & a1 & ~a0;
assign y3 = ~a3 & ~a2 & a1 & a0;
assign y4 = ~a3 & a2 & ~a1 & ~a0;
assign y5 = ~a3 & a2 & ~a1 & a0;
assign y6 = ~a3 & a2 & a1 & ~a0;
assign y7 = ~a3 & a2 & a1 & a0;
assign y8 = a3 & ~a2 & ~a1 & ~a0;
assign y9 = a3 & ~a2 & ~a1 & a0;
assign y10 = a3 & ~a2 & a1 & ~a0;
assign y11 = a3 & ~a2 & a1 & a0;
assign y12 = a3 & a2 & ~a1 & ~a0;
assign y13 = a3 & a2 & ~a1 & a0;
assign y14 = a3 & a2 & a1 & ~a0;
assign y15 = a3 & a2 & a1 & a0;

endmodule
```

### Testbench Code

```verilog
module decoder_4to16_dataflow_tb;

reg a3;
reg a2;
reg a1;
reg a0;

wire y0, y1, y2, y3;
wire y4, y5, y6, y7;
wire y8, y9, y10, y11;
wire y12, y13, y14, y15;

decoder_4to16_dataflow uut(
    .a3(a3),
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
    .y7(y7),
    .y8(y8),
    .y9(y9),
    .y10(y10),
    .y11(y11),
    .y12(y12),
    .y13(y13),
    .y14(y14),
    .y15(y15)
);

initial begin
    $dumpfile("decoder_4to16_dataflow.vcd");
    $dumpvars(0, decoder_4to16_dataflow_tb);

    a3=0; a2=0; a1=0; a0=0;
    #10;
    a3=0; a2=0; a1=0; a0=1;
    #10;
    a3=0; a2=0; a1=1; a0=0;
    #10;
    a3=0; a2=0; a1=1; a0=1;
    #10;
    a3=0; a2=1; a1=0; a0=0;
    #10;
    a3=0; a2=1; a1=0; a0=1;
    #10;
    a3=0; a2=1; a1=1; a0=0;
    #10;
    a3=0; a2=1; a1=1; a0=1;
    #10;
    a3=1; a2=0; a1=0; a0=0;
    #10;
    a3=1; a2=0; a1=0; a0=1;
    #10;
    a3=1; a2=0; a1=1; a0=0;
    #10;
    a3=1; a2=0; a1=1; a0=1;
    #10;
    a3=1; a2=1; a1=0; a0=0;
    #10;
    a3=1; a2=1; a1=0; a0=1;
    #10;
    a3=1; a2=1; a1=1; a0=0;
    #10;
    a3=1; a2=1; a1=1; a0=1;
    #10;

    $finish;
end

endmodule
```

## Output Waveform of Method 1: Dataflow Modeling

![Dataflow Waveform](DATAFLOW_WAVE.png)


## Method 2: Hierarchical Design

### Description

In hierarchical design, the 4:16 Decoder is constructed using two reusable 3:8 Decoder modules.

Both smaller decoders receive the same lower three input bits.

The most significant input bit, a3, determines which decoder is enabled.

### Enable Logic

```verilog
assign en1 = ~a3;
assign en2 = a3;
```

- When a3 = 0, the first decoder is enabled and generates outputs y0 to y7.
- When a3 = 1, the second decoder is enabled and generates outputs y8 to y15.

### Reusable 3:8 Decoder with Enable

```verilog
module decoder_3to8_enable(
    input en,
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

assign y0 = en & ~a2 & ~a1 & ~a0;
assign y1 = en & ~a2 & ~a1 & a0;
assign y2 = en & ~a2 & a1 & ~a0;
assign y3 = en & ~a2 & a1 & a0;
assign y4 = en & a2 & ~a1 & ~a0;
assign y5 = en & a2 & ~a1 & a0;
assign y6 = en & a2 & a1 & ~a0;
assign y7 = en & a2 & a1 & a0;

endmodule
```

### Hierarchical Verilog Design Code

```verilog
module decoder_4to16_hierarchical(
    input a3,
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
    output y7,
    output y8,
    output y9,
    output y10,
    output y11,
    output y12,
    output y13,
    output y14,
    output y15
);

wire en1;
wire en2;

assign en1 = ~a3;
assign en2 = a3;

decoder_3to8_enable decoder_low(
    .en(en1),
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

decoder_3to8_enable decoder_high(
    .en(en2),
    .a2(a2),
    .a1(a1),
    .a0(a0),
    .y0(y8),
    .y1(y9),
    .y2(y10),
    .y3(y11),
    .y4(y12),
    .y5(y13),
    .y6(y14),
    .y7(y15)
);

endmodule
```

### Hierarchical Testbench Code

```verilog
module decoder_4to16_hierarchical_tb;

reg a3;
reg a2;
reg a1;
reg a0;

wire y0, y1, y2, y3;
wire y4, y5, y6, y7;
wire y8, y9, y10, y11;
wire y12, y13, y14, y15;

decoder_4to16_hierarchical uut(
    .a3(a3),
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
    .y7(y7),
    .y8(y8),
    .y9(y9),
    .y10(y10),
    .y11(y11),
    .y12(y12),
    .y13(y13),
    .y14(y14),
    .y15(y15)
);

initial begin
    $dumpfile("decoder_4to16_hierarchical.vcd");
    $dumpvars(0, decoder_4to16_hierarchical_tb);

    a3=0; a2=0; a1=0; a0=0;
    #10;
    a3=0; a2=0; a1=0; a0=1;
    #10;
    a3=0; a2=0; a1=1; a0=0;
    #10;
    a3=0; a2=0; a1=1; a0=1;
    #10;
    a3=0; a2=1; a1=0; a0=0;
    #10;
    a3=0; a2=1; a1=0; a0=1;
    #10;
    a3=0; a2=1; a1=1; a0=0;
    #10;
    a3=0; a2=1; a1=1; a0=1;
    #10;

    a3=1; a2=0; a1=0; a0=0;
    #10;
    a3=1; a2=0; a1=0; a0=1;
    #10;
    a3=1; a2=0; a1=1; a0=0;
    #10;
    a3=1; a2=0; a1=1; a0=1;
    #10;
    a3=1; a2=1; a1=0; a0=0;
    #10;
    a3=1; a2=1; a1=0; a0=1;
    #10;
    a3=1; a2=1; a1=1; a0=0;
    #10;
    a3=1; a2=1; a1=1; a0=1;
    #10;

    $finish;
end

endmodule
```

## Output Waveform of Method 2: Hierarchical Design

![Hierarchical Waveform](HIERARCHICAL_WAVE.png)

## Comparison of Both Methods

| Feature | Dataflow Modeling | Hierarchical Design |
|---|---|---|
| Implementation | Direct Boolean expressions | Two 3:8 decoder instances |
| Main concept | Boolean logic | Module reuse |
| Internal structure | Direct output equations | Enable-controlled submodules |
| Number of outputs | 16 | 16 |
| Input combinations tested | 16 | 16 |
| Expected functionality | 4:16 Decoder | 4:16 Decoder |

Both implementations describe the same decoder functionality.

## Testbench Strategy

The 4:16 Decoder has four binary inputs.

Therefore, the number of possible input combinations is:

2⁴ = 16

Both implementations are tested using all 16 possible input combinations.

Each test case verifies that the corresponding output becomes HIGH while the remaining outputs stay LOW.

This provides exhaustive input-combination coverage for the binary inputs.

## Simulation Results

Both implementations were simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.

The observed output waveforms match the expected truth table.

Both implementations produce the same output behavior for all 16 tested input combinations.

## Learning Outcomes

- Understood the working principle of a 4:16 Decoder.
- Derived Boolean expressions for all sixteen outputs.
- Implemented a 4:16 Decoder using dataflow modeling.
- Learned hierarchical digital design.
- Created a reusable 3:8 Decoder with an enable input.
- Learned how enable signals control individual hardware modules.
- Practiced module instantiation and port mapping.
- Built a larger circuit using two smaller decoder modules.
- Tested all 16 possible input combinations.
- Compared two different Verilog implementation methods.
- Verified both designs using Icarus Verilog and GTKWave.
- Improved understanding of RTL design and modular hardware development.