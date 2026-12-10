# Day 11 - Full Subtractor

## Objective

Design and simulate a Full Subtractor using Verilog.

## Truth Table

| A | B | Bin | Difference | Bout |
|---|---|-----|------------|------|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

## Logic Used

### Difference

```text
Difference = (A XOR B) XOR Bin
```

### Borrow Out

```text
Bout = (~A & B) | (~(A XOR B) & Bin)
```

## Circuit Description

A Full Subtractor is constructed using:

- Two Half Subtractors
- One OR Gate

The first Half Subtractor subtracts B from A and generates an intermediate difference and borrow.

The second Half Subtractor subtracts Bin from the intermediate difference.

The borrow outputs from both Half Subtractors are combined using an OR gate to generate Bout.


## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module full_subtractor(
    input a,
    input b,
    input bin,
    output difference,
    output bout
);

wire diff1;
wire borrow1;
wire borrow2;

assign diff1 = a ^ b;
assign difference = diff1 ^ bin;

assign borrow1 = (~a) & b;
assign borrow2 = (~diff1) & bin;

assign bout = borrow1 | borrow2;

endmodule
```

## Testbench Code

```verilog
module full_subtractor_tb;

reg a;
reg b;
reg bin;

wire difference;
wire bout;

full_subtractor uut(
    .a(a),
    .b(b),
    .bin(bin),
    .difference(difference),
    .bout(bout)
);

initial begin
    $dumpfile("full_subtractor.vcd");
    $dumpvars(0, full_subtractor_tb);

    a=0; b=0; bin=0;
    #10;

    a=0; b=0; bin=1;
    #10;

    a=0; b=1; bin=0;
    #10;

    a=0; b=1; bin=1;
    #10;

    a=1; b=0; bin=0;
    #10;

    a=1; b=0; bin=1;
    #10;

    a=1; b=1; bin=0;
    #10;

    a=1; b=1; bin=1;
    #10;

    $finish;
end

endmodule
```

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned the difference between Half Subtractor and Full Subtractor
- Understood Borrow In (Bin) and Borrow Out (Bout)
- Used internal wires in a Verilog design
- Built a Full Subtractor using two Half Subtractors and an OR gate
- Tested all 8 possible input combinations
- Verified the design using GTKWave
- Practiced hierarchical digital circuit design