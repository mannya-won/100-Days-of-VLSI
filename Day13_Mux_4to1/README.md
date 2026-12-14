# Day 13 - 4:1 Multiplexer (MUX)

## Objective

Design and simulate a 4:1 Multiplexer (MUX) using Verilog.

## Selection Table

| s1 | s0 | Selected Input | Output |
|----|----|---------------|--------|
| 0 | 0 | i0 | y = i0 |
| 0 | 1 | i1 | y = i1 |
| 1 | 0 | i2 | y = i2 |
| 1 | 1 | i3 | y = i3 |

## Logic Used

A 4:1 Multiplexer selects one of four input signals and forwards it to the output based on the values of the select lines.

### Selection Logic

```text
s1s0 = 00 → y = i0
s1s0 = 01 → y = i1
s1s0 = 10 → y = i2
s1s0 = 11 → y = i3
```

### Verilog Expression

```verilog
assign y = (s1 == 0 && s0 == 0) ? i0 :
           (s1 == 0 && s0 == 1) ? i1 :
           (s1 == 1 && s0 == 0) ? i2 :
                                  i3;
```

## Circuit Description

A 4:1 Multiplexer has:

### Inputs

```text
i0
i1
i2
i3
```

### Select Lines

```text
s1
s0
```

### Output

```text
y
```

The select lines determine which input is connected to the output.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module mux_4to1(
    input i0,
    input i1,
    input i2,
    input i3,
    input s0,
    input s1,
    output y
);

assign y = (s1 == 0 && s0 == 0) ? i0 :
           (s1 == 0 && s0 == 1) ? i1 :
           (s1 == 1 && s0 == 0) ? i2 :
                                  i3;

endmodule
```

## Testbench Strategy

A 4:1 Multiplexer has:

- 4 data inputs (`i0`, `i1`, `i2`, `i3`)
- 2 select inputs (`s1`, `s0`)

This results in:

```text
2⁶ = 64
```

possible input combinations.

Instead of testing all 64 combinations, the data inputs were fixed as:

```text
i0 = 0
i1 = 1
i2 = 0
i3 = 1
```

and only the select lines were varied:

```text
00 → select i0
01 → select i1
10 → select i2
11 → select i3
```

This reduced the verification to 4 meaningful test cases while still proving that the multiplexer correctly selects each input.

## Testbench Code

```verilog
module mux_4to1_tb;

reg i0;
reg i1;
reg i2;
reg i3;

reg s0;
reg s1;

wire y;

mux_4to1 uut(
    .i0(i0),
    .i1(i1),
    .i2(i2),
    .i3(i3),
    .s0(s0),
    .s1(s1),
    .y(y)
);

initial begin

    $dumpfile("mux_4to1.vcd");
    $dumpvars(0, mux_4to1_tb);

    i0 = 0;
    i1 = 1;
    i2 = 0;
    i3 = 1;

    s1 = 0; s0 = 0;
    #10;

    s1 = 0; s0 = 1;
    #10;

    s1 = 1; s0 = 0;
    #10;

    s1 = 1; s0 = 1;
    #10;

    $finish;

end

endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned the concept of a 4:1 Multiplexer
- Understood the role of select lines in data routing
- Learned how a multiplexer chooses one input from multiple inputs
- Implemented a 4:1 MUX using Verilog conditional operators
- Designed and simulated a data-selection circuit
- Verified the functionality using GTKWave
- Understood the difference between data inputs and select inputs