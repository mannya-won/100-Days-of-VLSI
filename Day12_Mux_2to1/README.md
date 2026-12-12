# Day 12 - 2:1 Multiplexer (MUX)

## Objective

Design and simulate a 2:1 Multiplexer (MUX) using Verilog.

## Truth Table

| i0 | i1 | sel | y |
|----|----|-----|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

## Logic Used

When:

```text
sel = 0
```

the output follows:

```text
y = i0
```

When:

```text
sel = 1
```

the output follows:

```text
y = i1
```

### Verilog Expression

```verilog
assign y = sel ? i1 : i0;
```

## Circuit Description

A 2:1 Multiplexer selects one of two input signals and forwards the selected signal to the output based on the value of the select line (`sel`).

- If `sel = 0`, input `i0` is selected.
- If `sel = 1`, input `i1` is selected.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module mux_2to1(
    input i0,
    input i1,
    input sel,
    output y
);

assign y = sel ? i1 : i0;

endmodule
```

## Testbench Code

```verilog
module mux_2to1_tb;

reg i0;
reg i1;
reg sel;

wire y;

mux_2to1 uut(
    .i0(i0),
    .i1(i1),
    .sel(sel),
    .y(y)
);

initial begin
    $dumpfile("mux_2to1.vcd");
    $dumpvars(0, mux_2to1_tb);

    i0=0; i1=0; sel=0;
    #10;

    i0=0; i1=0; sel=1;
    #10;

    i0=0; i1=1; sel=0;
    #10;

    i0=0; i1=1; sel=1;
    #10;

    i0=1; i1=0; sel=0;
    #10;

    i0=1; i1=0; sel=1;
    #10;

    i0=1; i1=1; sel=0;
    #10;

    i0=1; i1=1; sel=1;
    #10;

    $finish;
end

endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned the concept of data selection using a Multiplexer
- Understood the role of the select line (`sel`)
- Designed and simulated a 2:1 Multiplexer in Verilog
- Learned the Verilog conditional operator (`?:`)
- Verified the output waveform using GTKWave
- Understood how multiplexers are used for data routing in digital systems