# Day 17 - 1:8 Demultiplexer (DEMUX)

## Objective

Design and simulate a 1:8 Demultiplexer (DEMUX) using Verilog and verify its functionality using Icarus Verilog and GTKWave.

## Truth Table

| d | s2 | s1 | s0 | y0 | y1 | y2 | y3 | y4 | y5 | y6 | y7 |
|---|----|----|----|----|----|----|----|----|----|----|----|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

## Logic Used

A 1:8 Demultiplexer routes a single data input to one of eight outputs based on three select lines.

### Selection Logic

- s2s1s0 = 000 → y0 = d
- s2s1s0 = 001 → y1 = d
- s2s1s0 = 010 → y2 = d
- s2s1s0 = 011 → y3 = d
- s2s1s0 = 100 → y4 = d
- s2s1s0 = 101 → y5 = d
- s2s1s0 = 110 → y6 = d
- s2s1s0 = 111 → y7 = d

All unselected outputs remain at logic 0.

When d = 0, all eight outputs remain 0 regardless of the select lines.

### Boolean Expressions

```verilog
assign y0 = d & ~s2 & ~s1 & ~s0;
assign y1 = d & ~s2 & ~s1 & s0;
assign y2 = d & ~s2 & s1 & ~s0;
assign y3 = d & ~s2 & s1 & s0;
assign y4 = d & s2 & ~s1 & ~s0;
assign y5 = d & s2 & ~s1 & s0;
assign y6 = d & s2 & s1 & ~s0;
assign y7 = d & s2 & s1 & s0;
```

## Circuit Description

A 1:8 Demultiplexer consists of:

- One data input (d)
- Three select lines (s2, s1, s0)
- Eight outputs (y0 to y7)

The select lines determine which output receives the input data.

The circuit is implemented using AND and NOT operations.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module demux_1to8(
    input d,
    input s2,
    input s1,
    input s0,
    output y0,
    output y1,
    output y2,
    output y3,
    output y4,
    output y5,
    output y6,
    output y7
);

assign y0 = d & ~s2 & ~s1 & ~s0;
assign y1 = d & ~s2 & ~s1 & s0;
assign y2 = d & ~s2 & s1 & ~s0;
assign y3 = d & ~s2 & s1 & s0;
assign y4 = d & s2 & ~s1 & ~s0;
assign y5 = d & s2 & ~s1 & s0;
assign y6 = d & s2 & s1 & ~s0;
assign y7 = d & s2 & s1 & s0;

endmodule
```

## Testbench Code

```verilog
module demux_1to8_tb;

reg d;
reg s2;
reg s1;
reg s0;

wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;

demux_1to8 uut(
    .d(d),
    .s2(s2),
    .s1(s1),
    .s0(s0),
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

    $dumpfile("demux_1to8.vcd");
    $dumpvars(0, demux_1to8_tb);

    d=0; s2=0; s1=0; s0=0;
    #10;
    d=0; s2=0; s1=0; s0=1;
    #10;
    d=0; s2=0; s1=1; s0=0;
    #10;
    d=0; s2=0; s1=1; s0=1;
    #10;
    d=0; s2=1; s1=0; s0=0;
    #10;
    d=0; s2=1; s1=0; s0=1;
    #10;
    d=0; s2=1; s1=1; s0=0;
    #10;
    d=0; s2=1; s1=1; s0=1;
    #10;

    d=1; s2=0; s1=0; s0=0;
    #10;
    d=1; s2=0; s1=0; s0=1;
    #10;
    d=1; s2=0; s1=1; s0=0;
    #10;
    d=1; s2=0; s1=1; s0=1;
    #10;
    d=1; s2=1; s1=0; s0=0;
    #10;
    d=1; s2=1; s1=0; s0=1;
    #10;
    d=1; s2=1; s1=1; s0=0;
    #10;
    d=1; s2=1; s1=1; s0=1;
    #10;

    $finish;

end

endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Testbench Strategy

The 1:8 Demultiplexer has:

- 1 data input
- 3 select inputs

Therefore, the total number of possible input combinations is:

2⁴ = 16

Unlike the 8:1 MUX, where only 8 selected combinations were tested out of 2048 possible combinations, all 16 combinations are included in this testbench.

The test cases are divided into two groups:

### Case 1: d = 0

All eight select-line combinations are tested while keeping d = 0.

Expected result: All outputs remain 0.

### Case 2: d = 1

All eight select-line combinations are tested while keeping d = 1.

Expected result: Only the selected output becomes 1.

This provides exhaustive input-combination coverage for the binary inputs of the 1:8 DEMUX.

## Learning Outcomes

- Understood the working principle of a 1:8 Demultiplexer.
- Learned how three select lines control eight outputs.
- Derived Boolean expressions from the truth table.
- Implemented a 1:8 DEMUX using Verilog.
- Practiced writing Verilog design and testbench modules independently.
- Learned the importance of testing both data input values.
- Developed a testbench covering all 16 possible input combinations.
- Practiced waveform verification using Icarus Verilog and GTKWave.
- Improved understanding of data routing in combinational circuits.