# Day 14 - 8:1 Multiplexer (MUX)

## Objective

Design and simulate an 8:1 Multiplexer (MUX) using Verilog.

## Selection Table


| s2 | s1 | s0 | Selected input | output |
|---|---|-----|------------|------|
| 0 | 0 | 0 | i0 | y=i0 |
| 0 | 0 | 1 | i1 | y=i1 |
| 0 | 1 | 0 | i2 | y=i2 |
| 0 | 1 | 1 | i3 | y=i3 |
| 1 | 0 | 0 | i4 | y=i4 |
| 1 | 0 | 1 | i5 | y=i5 |
| 1 | 1 | 0 | i6 | y=i6 |
| 1 | 1 | 1 | i7 | y=i7 |

## Logic Used

An 8:1 Multiplexer selects one of eight input signals and forwards it to the output based on the values of the select lines.

### Selection Logic

```text
s2s1s0 = 000 → y = i0
s2s1s0 = 001 → y = i1
s2s1s0 = 010 → y = i2
s2s1s0 = 011 → y = i3
s2s1s0 = 100 → y = i4
s2s1s0 = 101 → y = i5
s2s1s0 = 110 → y = i6
s2s1s0 = 111 → y = i7
```

### Verilog Expression

```verilog
assign y = (s2 == 0 && s1 == 0 && s0 == 0) ? i0 :
           (s2 == 0 && s1 == 0 && s0 == 1) ? i1 :
           (s2 == 0 && s1 == 1 && s0 == 0) ? i2 :
           (s2 == 0 && s1 == 1 && s0 == 1) ? i3 :
           (s2 == 1 && s1 == 0 && s0 == 0) ? i4 :
           (s2 == 1 && s1 == 0 && s0 == 1) ? i5 :
           (s2 == 1 && s1 == 1 && s0 == 0) ? i6 :
                                             i7;
```

## Circuit Description

An 8:1 Multiplexer has:

### Inputs

```text
i0
i1
i2
i3
i4
i5
i6
i7
```

### Select Lines

```text
s2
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
module mux_8to1(
    input i0,
    input i1,
    input i2,
    input i3,
    input i4,
    input i5,
    input i6,
    input i7,
    input s0,
    input s1,
    input s2,
    output y
);
assign y = (s2==0 && s1==0 && s0==0) ? i0:
(s2==0 && s1==0 && s0==1) ? i1:
(s2==0 && s1==1 && s0==0) ? i2:
(s2==0 && s1==1 && s0==1) ? i3:
(s2==1 && s1==0 && s0==0) ? i4:
(s2==1 && s1==0 && s0==1) ? i5:
(s2==1 && s1==1 && s0==0) ? i6:
i7;
endmodule
```

## Testbench Strategy

An 8:1 Multiplexer has:

- 8 data inputs (`i0`, `i1`, `i2`, `i3`)
- 3 select inputs (`s2`, `s1`, `s0`)

This results in:

```text
2^11 = 2048
```

possible input combinations.

Instead of testing all 2048 combinations, the data inputs were fixed as:

```text
i0 = 0
i1 = 1
i2 = 0
i3 = 1
i4 = 0
i5 = 1
i6 = 0
i7 = 1
```

and only the select lines were varied:

```text
000 → select i0
001 → select i1
010 → select i2
011 → select i3
100 → select i4
101 → select i5
110 → select i6
111 → select i7
```

This reduced the verification to 8 meaningful test cases while still proving that the multiplexer correctly selects each input.

## Testbench Code

```verilog
module mux_8to1_tb;
reg i0;
reg i1;
reg i2;
reg i3;
reg i4;
reg i5;
reg i6;
reg i7;
reg s0;
reg s1;
reg s2;
wire y;
mux_8to1 uut(
    .i0(i0),
    .i1(i1),
    .i2(i2),
    .i3(i3),
    .i4(i4),
    .i5(i5),
    .i6(i6),
    .i7(i7),
    .s0(s0),
    .s1(s1),
    .s2(s2),
    .y(y)
);
initial begin
    $dumpfile("mux_8to1.vcd");
    $dumpvars(0, mux_8to1_tb);
    i0=0;
    i1=1;
    i2=0;
    i3=1;
    i4=0;
    i5=1;
    i6=0;
    i7=1;
    s2=0; s1=0; s0=0;
    #10;
    s2=0; s1=0; s0=1;
    #10;
    s2=0; s1=1; s0=0;
    #10;
    s2=0; s1=1; s0=1;
    #10;
    s2=1; s1=0; s0=0;
    #10;
    s2=1; s1=0; s0=1;
    #10;
    s2=1; s1=1; s0=0;
    #10;
    s2=1; s1=1; s0=1;
    #10;
    $finish;
end
endmodule
```


## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned the concept of an 8:1 Multiplexer
- Understood the role of select lines in data routing
- Learned how a multiplexer chooses one input from multiple inputs
- Implemented an 8:1 MUX using Verilog conditional operators
- Designed and simulated a data-selection circuit
- Verified the functionality using GTKWave
- Understood the difference between data inputs and select inputs