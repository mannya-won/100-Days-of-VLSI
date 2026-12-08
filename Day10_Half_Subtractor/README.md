# Day 10 - Half Subtractor

## Objective

Design and simulate a Half Subtractor using Verilog.

## Truth Table

| A | B | Difference | Borrow |
|---|---|-----------|--------|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |

## Logic Used

Difference = A XOR B

Borrow = ~A AND B

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module half_subtractor(
    input a,
    input b,
    output difference,
    output borrow
);

assign difference = a ^ b;
assign borrow = (~a) & b;

endmodule
```

## Testbench Code

```verilog
module half_subtractor_tb;

reg a;
reg b;

wire difference;
wire borrow;

half_subtractor uut(
    .a(a),
    .b(b),
    .difference(difference),
    .borrow(borrow)
);

initial begin
    $dumpfile("half_subtractor.vcd");
    $dumpvars(0, half_subtractor_tb);

    a=0; b=0;
    #10;

    a=0; b=1;
    #10;

    a=1; b=0;
    #10;

    a=1; b=1;
    #10;

    $finish;
end

endmodule
```

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

## Learning Outcomes

- Learned binary subtraction
- Understood the concept of Borrow
- Learned the difference between Carry and Borrow
- Designed a Half Subtractor using combinational logic
- Implemented Difference and Borrow logic in Verilog
- Verified the design using GTKWave