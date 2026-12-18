# Day 16 - 1:4 Demultiplexer (DEMUX)

## Objective

Design and simulate a 1:4 Demultiplexer (DEMUX) using Verilog and verify its functionality using Icarus Verilog and GTKWave.

## Truth Table

| d | s1 | s0 | y0 | y1 | y2 | y3 |
|---|----|----|----|----|----|----|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## Logic Used

A 1:4 Demultiplexer routes a single data input to one of four outputs based on two select lines.

### Selection Logic

- s1s0 = 00 → y0 = d
- s1s0 = 01 → y1 = d
- s1s0 = 10 → y2 = d
- s1s0 = 11 → y3 = d

All unselected outputs remain at logic 0.

When d = 0, all four outputs are 0 regardless of the select lines.

### Boolean Expressions

```verilog
assign y0 = d & ~s1 & ~s0;
assign y1 = d & ~s1 & s0;
assign y2 = d & s1 & ~s0;
assign y3 = d & s1 & s0;
```

## Circuit Description

A 1:4 Demultiplexer consists of:

- One data input (d)
- Two select inputs (s1, s0)
- Four outputs (y0, y1, y2, y3)

The select lines determine which output receives the input data.

The circuit is implemented using AND and NOT operations.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module demux_1to4(
    input d,
    input s0,
    input s1,
    output y0,
    output y1,
    output y2,
    output y3
);

assign y0 = d & ~s1 & ~s0;
assign y1 = d & ~s1 & s0;
assign y2 = d & s1 & ~s0;
assign y3 = d & s1 & s0;

endmodule
```

## Testbench Code

```verilog
module demux_1to4_tb;

reg d;
reg s0;
reg s1;

wire y0;
wire y1;
wire y2;
wire y3;

demux_1to4 uut(
    .d(d),
    .s0(s0),
    .s1(s1),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin

    $dumpfile("demux_1to4.vcd");
    $dumpvars(0, demux_1to4_tb);

    d=0; s1=0; s0=0;
    #10;

    d=0; s1=0; s0=1;
    #10;

    d=0; s1=1; s0=0;
    #10;

    d=0; s1=1; s0=1;
    #10;

    d=1; s1=0; s0=0;
    #10;

    d=1; s1=0; s0=1;
    #10;

    d=1; s1=1; s0=0;
    #10;

    d=1; s1=1; s0=1;
    #10;

    $finish;

end

endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Simulation Results

The design was simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.

All 8 possible input combinations were tested.

### Observations

- When d = 0, all outputs remain 0.
- When d = 1 and s1s0 = 00, y0 becomes 1.
- When d = 1 and s1s0 = 01, y1 becomes 1.
- When d = 1 and s1s0 = = 11, y3 becomes 1.

The simulated waveforms match the expected truth table.

## Learning Outcomes

- Understood the working principle of a 1:4 Demultiplexer.
- Learned how two select lines control four outputs.
- Derived Boolean expressions from the truth table.
- Implemented a 1:4 DEMUX using Verilog.
- Practiced writing Verilog design and testbench modules independently.
- Tested all 8 possible input combinations.
- Verified the output waveforms using GTKWave.
- Improved understanding of data routing in combinational circuits.