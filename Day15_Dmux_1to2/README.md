# Day 15 - 1:2 Demultiplexer (DEMUX)

## Objective

Design and simulate a 1:2 Demultiplexer (DEMUX) using Verilog.

## Truth Table

| d | sel | y0 | y1 |
|---|-----|----|----|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## Logic Used

A Demultiplexer routes a single input to one of multiple outputs based on the select line.

### Selection Logic

```text
sel = 0 → y0 = d, y1 = 0

sel = 1 → y0 = 0, y1 = d
```

### Verilog Expressions

```verilog
assign y0 = d & ~sel;
assign y1 = d & sel;
```

## Circuit Description

A 1:2 Demultiplexer has:

### Inputs

```text
d
sel
```

### Outputs

```text
y0
y1
```

The select line determines which output receives the input data.

- When `sel = 0`, the input is routed to `y0`.
- When `sel = 1`, the input is routed to `y1`.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module demux_1to2(
    input d,
    input sel,
    output y0,
    output y1
);
assign y0 = d & ~sel;
assign y1 = d & sel;
endmodule
```

## Testbench Code

```verilog
module demux_1to2_tb;
reg d;
reg sel;
wire y0;
wire y1;
demux_1to2 uut(
    .d(d),
    .sel(sel),
    .y0(y0),
    .y1(y1)
);
initial begin
    $dumpfile("demux_1to2.vcd");
    $dumpvars(0, demux_1to2_tb);
    d=0; sel=0;
    #10;
    d=0; sel=1;
    #10;
    d=1; sel=0;
    #10;
    d=1; sel=1;
    #10;
    $finish;
end
endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned the concept of a Demultiplexer (DEMUX)
- Understood the difference between a Multiplexer and a Demultiplexer
- Learned how a single data input can be routed to multiple outputs
- Implemented a 1:2 DEMUX using Verilog
- Understood the role of the select line in output selection
- Verified the output waveform using GTKWave
- Practiced designing data-routing circuits