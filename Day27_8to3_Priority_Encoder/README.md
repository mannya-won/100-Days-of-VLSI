# Day 27 - 8:3 Priority Encoder with Validity Detection

## Objective

Design and simulate an 8:3 Priority Encoder with Validity Detection using Verilog HDL.

Understand priority-based encoding, derive and simplify Boolean expressions, and verify the functionality using Icarus Verilog and GTKWave.

## Introduction

A Priority Encoder is a combinational logic circuit that converts active input signals into a binary-encoded output according to a predefined priority order.

Unlike a normal binary encoder, a priority encoder can handle multiple HIGH inputs simultaneously.

When multiple inputs are HIGH, the encoder selects the input with the highest priority.

The 8:3 Priority Encoder consists of:

- Eight inputs: `i7`, `i6`, `i5`, `i4`, `i3`, `i2`, `i1`, `i0`
- Three encoded outputs: `y2`, `y1`, `y0`
- One validity output: `valid`

### Priority Order

**i7 > i6 > i5 > i4 > i3 > i2 > i1 > i0**

- `i7` has the highest priority.
- `i0` has the lowest priority.
- When multiple inputs are HIGH, the highest-priority active input is selected.
- When all inputs are LOW, `valid = 0`.

## Priority Truth Table

| Input Pattern (i7...i0) | y2 | y1 | y0 | valid |
|-------------------------|----|----|----|-------|
| 1XXXXXXX                | 1  | 1  | 1  | 1     |
| 01XXXXXX                | 1  | 1  | 0  | 1     |
| 001XXXXX                | 1  | 0  | 1  | 1     |
| 0001XXXX                | 1  | 0  | 0  | 1     |
| 00001XXX                | 0  | 1  | 1  | 1     |
| 000001XX                | 0  | 1  | 0  | 1     |
| 0000001X                | 0  | 0  | 1  | 1     |
| 00000001                | 0  | 0  | 0  | 1     |
| 00000000                | 0  | 0  | 0  | 0     |

Here, `X` represents a don't-care condition.

When a higher-priority input is HIGH, the values of lower-priority inputs do not affect the encoded output.

## Boolean Expressions

The Boolean expressions are derived from the priority truth table.

### Encoded Output y2

The most significant output bit becomes HIGH whenever any input from `i4` to `i7` is HIGH.

**y2 = i7 + i6 + i5 + i4**

### Encoded Output y1

The output `y1` becomes HIGH when:

- `i7` or `i6` is HIGH.
- `i3` or `i2` is HIGH, provided `i5` and `i4` are LOW and no higher-priority input overrides them.

The simplified expression is:

**y1 = (i7 + i6) + i5'i4'(i3 + i2)**

### Encoded Output y0

The output `y0` becomes HIGH when the highest-priority active input is one of:

- `i7`
- `i5`
- `i3`
- `i1`

The original Boolean expression is:

**y0 = i7 + i7'i6'i5 + i7'i6'i5'i4'i3 + i7'i6'i5'i4'i3'i2'i1**

Using the Boolean identity:

**A + A'B = A + B**

The expression can be simplified by factoring common terms and eliminating redundant complemented variables.

The final simplified expression is:

**y0 = i7 + i6'(i5 + i4'(i3 + i2'i1))**

This nested expression preserves the priority order while reducing repeated Boolean conditions.

### Validity Output

The validity output becomes HIGH whenever at least one input is HIGH.

**valid = i7 + i6 + i5 + i4 + i3 + i2 + i1 + i0**

## Logic Diagram

The logic diagram represents the simplified Boolean expressions using interconnected logic gates.

![Logic Diagram](Logic_Diagram.png)

The circuit uses:

- OR gates
- AND gates
- NOT gates

The diagram shows how the eight input signals are combined to generate the three encoded outputs and the validity signal.

## Verilog Design Code

**File:** `priority_encoder_8to3.v`

```verilog
module priority_encoder_8to3(
    input i7,
    input i6,
    input i5,
    input i4,
    input i3,
    input i2,
    input i1,
    input i0,
    output y2,
    output y1,
    output y0,
    output valid
);

assign y2 = i7 | i6 | i5 | i4;

assign y1 = (i7 | i6) | (~i5 & ~i4 & (i3 | i2));

assign y0 = i7 | (~i6 & (i5 | (~i4 & (i3 | (~i2 & i1)))));

assign valid = i7 | i6 | i5 | i4 | i3 | i2 | i1 | i0;

endmodule
```

## Testbench Code

**File:** `priority_encoder_8to3_tb.v`

```verilog
module priority_encoder_8to3_tb;

reg [7:0] input_vector;

wire y2, y1, y0, valid;

integer i;

priority_encoder_8to3 uut(
    .i7(input_vector[7]),
    .i6(input_vector[6]),
    .i5(input_vector[5]),
    .i4(input_vector[4]),
    .i3(input_vector[3]),
    .i2(input_vector[2]),
    .i1(input_vector[1]),
    .i0(input_vector[0]),
    .y2(y2),
    .y1(y1),
    .y0(y0),
    .valid(valid)
);

initial begin

    $dumpfile("priority_encoder_8to3.vcd");
    $dumpvars(0, priority_encoder_8to3_tb);

    for (i = 0; i < 256; i = i + 1) begin
        input_vector = i;
        #10;
    end

    $finish;

end

endmodule
```

## Testbench Strategy

The 8:3 Priority Encoder has eight binary inputs.

Therefore, the total number of possible input combinations is:

**2⁸ = 256**

Instead of manually writing 256 test cases, a `for` loop is used to generate all possible combinations automatically.

### Input Vector

```verilog
reg [7:0] input_vector;
```

The input vector groups the eight input signals into a single 8-bit variable.

Each bit is connected to its corresponding encoder input.

### For Loop

```verilog
for (i = 0; i < 256; i = i + 1) begin
    input_vector = i;
    #10;
end
```

The loop:

1. Starts with input value 0.
2. Applies the corresponding 8-bit binary combination.
3. Advances the simulation by 10 time units.
4. Increments the loop counter.
5. Continues until input value 255.

This ensures that all 256 possible binary input combinations are applied during simulation.

## Simulation Result

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

![Simulation Result](Simulation_Result.png)

### Simulation Observations

- The testbench applies all 256 binary input combinations.
- The waveform screenshot displays a selected portion of the simulation for better readability.
- The encoded outputs change according to the highest-priority active input.
- `valid` remains LOW when all inputs are LOW.
- `valid` becomes HIGH whenever at least one input is HIGH.
- Multiple active inputs are handled according to the predefined priority order.

The observed waveform is consistent with the expected priority encoder behavior.

## Learning Outcomes

- Understood the working principle of an 8:3 Priority Encoder.
- Learned how priority encoders handle multiple active inputs.
- Constructed a priority truth table using don't-care conditions.
- Derived Boolean expressions for all three encoded outputs.
- Applied Boolean algebra to simplify complex expressions.
- Used the identity `A + A'B = A + B` to eliminate redundant terms.
- Implemented priority-based encoding using Verilog HDL.
- Used an 8-bit input vector in the testbench.
- Applied all 256 input combinations automatically using a `for` loop.
- Analyzed the output waveform using GTKWave.
- Created a logic diagram representing the simplified Boolean expressions.
- Strengthened understanding of combinational logic and priority-based encoding.

## Conclusion

The 8:3 Priority Encoder with Validity Detection was designed and simulated using Verilog HDL.

The circuit selects the highest-priority active input and generates a validity signal whenever at least one input is HIGH.

The simulation waveform demonstrated the expected priority behavior, while the testbench applied all 256 possible input combinations.