# Day 26 - 4:2 Priority Encoder with Validity Detection

## Objective

Design and simulate a 4:2 Priority Encoder with Validity Detection using Verilog HDL.

Understand priority-based encoding, derive simplified Boolean expressions, and verify the functionality using Icarus Verilog and GTKWave.

## Introduction

A Priority Encoder is a combinational logic circuit that converts active input signals into binary-encoded outputs according to a predefined priority order.

Unlike a normal binary encoder, a priority encoder can handle multiple HIGH inputs simultaneously.

When multiple inputs are HIGH, the encoder selects the input with the highest priority.

The 4:2 Priority Encoder consists of:

- Four inputs: `i3`, `i2`, `i1`, `i0`
- Two encoded outputs: `y1`, `y0`
- One validity output: `valid`

### Priority Order

**i3 > i2 > i1 > i0**

- `i3` has the highest priority.
- `i0` has the lowest priority.
- When multiple inputs are HIGH, the highest-priority active input is selected.
- When all inputs are LOW, `valid = 0`.

## Priority Truth Table

| i3 | i2 | i1 | i0 | y1 | y0 | valid |
|----|----|----|----|----|----|-------|
| 1  | X  | X  | X  | 1  | 1  | 1     |
| 0  | 1  | X  | X  | 1  | 0  | 1     |
| 0  | 0  | 1  | X  | 0  | 1  | 1     |
| 0  | 0  | 0  | 1  | 0  | 0  | 1     |
| 0  | 0  | 0  | 0  | 0  | 0  | 0     |

Here, `X` represents a don't-care condition, meaning the corresponding lower-priority input can be either 0 or 1 without affecting the selected output.

## Boolean Expressions

The Boolean expressions are derived from the priority truth table.

### Encoded Output y1

**y1 = i3 + i2**

The output becomes HIGH whenever `i3` or `i2` is HIGH.

### Encoded Output y0

The original expression is:

**y0 = i3 + i3'i2'i1**

Using the Boolean identity:

**A + A'B = A + B**

The expression simplifies to:

**y0 = i3 + i2'i1**

This simplified expression implements the same priority behavior using fewer logic operations.

### Validity Output

**valid = i3 + i2 + i1 + i0**

The validity output becomes HIGH whenever at least one input is HIGH.

## Logic Diagram

The logic diagram represents the Boolean expressions using interconnected logic gates.

![Logic Diagram](Logic_Diagram.png)

The circuit uses:

- OR gates
- An AND gate
- A NOT gate

## Verilog Design Code

**File:** `priority_encoder_4to2.v`

```verilog
module priority_encoder_4to2(
    input i3,
    input i2,
    input i1,
    input i0,
    output y1,
    output y0,
    output valid
);

assign y1 = i3 | i2;
assign y0 = i3 | (~i2 & i1);
assign valid = i3 | i2 | i1 | i0;

endmodule
```

## Testbench Code

**File:** `priority_encoder_4to2_tb.v`

```verilog
module priority_encoder_4to2_tb;

reg [3:0] input_vector;

wire y1, y0, valid;

integer i;

priority_encoder_4to2 uut(
    .i3(input_vector[3]),
    .i2(input_vector[2]),
    .i1(input_vector[1]),
    .i0(input_vector[0]),
    .y1(y1),
    .y0(y0),
    .valid(valid)
);

initial begin

    $dumpfile("priority_encoder_4to2.vcd");
    $dumpvars(0, priority_encoder_4to2_tb);

    for (i = 0; i < 16; i = i + 1) begin
        input_vector = i;
        #10;
    end

    $finish;

end

endmodule
```


## Simulation Result

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

![Simulation Result](Simulation_Result.png)

### Simulation Observations

- The input vector progresses through all 16 binary combinations.
- `y1` remains LOW for input values 0–3 and HIGH for values 4–15.
- `y0` is HIGH for values 2–3 and 8–15.
- `valid` remains LOW only when all inputs are LOW.
- When multiple inputs are HIGH, the encoded output corresponds to the highest-priority active input.

The simulation results matched the expected priority truth table.

## Learning Outcomes

- Understood the working principle of a 4:2 Priority Encoder.
- Learned how priority encoders handle multiple active inputs.
- Constructed a priority truth table using don't-care conditions.
- Derived Boolean expressions for the encoded outputs.
- Applied Boolean algebra to simplify logic expressions.
- Implemented priority-based encoding using Verilog HDL.
- Used a 4-bit input vector in the testbench.
- Applied all 16 input combinations automatically using a `for` loop.
- Verified the circuit functionality using Icarus Verilog and GTKWave.
- Created a logic diagram representing the Boolean expressions.