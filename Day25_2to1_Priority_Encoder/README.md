# Day 25 - 2:1 Priority Encoder with Validity Detection

## Objective

Design and simulate a 2:1 Priority Encoder with Validity Detection using Verilog HDL.

Understand how priority encoders handle multiple active inputs and verify the functionality using Icarus Verilog and GTKWave.

## Introduction

A Priority Encoder is a combinational logic circuit that converts active input signals into a binary-encoded output based on a predefined priority order.

Unlike a normal binary encoder, a priority encoder can handle multiple HIGH inputs simultaneously.

When multiple inputs are HIGH, the encoder selects the input with the highest priority.

The 2:1 Priority Encoder consists of:

- Two inputs: `i1`, `i0`
- One encoded output: `y0`
- One validity output: `valid`

### Priority Order

**i1 > i0**

- `i1` has higher priority.
- `i0` has lower priority.
- When both inputs are HIGH, `i1` is selected.
- When both inputs are LOW, the output is invalid.

## Truth Table

| i1 | i0 | y0 | valid |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 |

### Explanation

- **00:** No active input. The validity output is LOW.
- **01:** Only `i0` is HIGH. The encoded output is `0`.
- **10:** Only `i1` is HIGH. The encoded output is `1`.
- **11:** Both inputs are HIGH. Since `i1` has higher priority, the encoded output remains `1`.

## Boolean Expressions

The Boolean expressions are derived from the truth table.

### Encoded Output

```verilog
assign y0 = i1;
```

The encoded output depends only on `i1`, since it has higher priority.

### Validity Output

```verilog
assign valid = i0 | i1;
```

The validity output becomes HIGH whenever at least one input is HIGH.

## Verilog Design Code

**File:** `priority_encoder_2to1.v`

```verilog
module priority_encoder_2to1(
    input i1,
    input i0,
    output y0,
    output valid
);

assign y0 = i1;
assign valid = i0 | i1;

endmodule
```

## Testbench Code

**File:** `priority_encoder_2to1_tb.v`

```verilog
module priority_encoder_2to1_tb;

reg i1;
reg i0;

wire y0;
wire valid;

priority_encoder_2to1 uut(
    .i1(i1),
    .i0(i0),
    .y0(y0),
    .valid(valid)
);

initial begin

    $dumpfile("priority_encoder_2to1.vcd");
    $dumpvars(0, priority_encoder_2to1_tb);

    i1=0; i0=0;
    #10;

    i1=0; i0=1;
    #10;

    i1=1; i0=0;
    #10;

    i1=1; i0=1;
    #10;

    $finish;

end

endmodule
```

## Logic Diagram

![Logic Diagram](Logic_Diagram.png)

The logic diagram represents the circuit using basic digital logic.

- The encoded output `y0` is directly connected to `i1`.
- The validity output is generated using an OR gate.
- No additional logic gates are required for the encoded output.

## Simulation Result

![Simulation Result](Simulation_Result.png)

### Simulation Observations

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

All four possible input combinations were tested.

| Input (i1i0) | Expected y0 | Expected valid | Observed Result |
|---|---|---|---|
| 00 | 0 | 0 | Correct |
| 01 | 0 | 1 | Correct |
| 10 | 1 | 1 | Correct |
| 11 | 1 | 1 | Correct |

The simulation results matched the expected truth table.

When both inputs were HIGH, the encoded output remained HIGH, confirming that `i1` has higher priority.

## Learning Outcomes

- Understood the working principle of a Priority Encoder.
- Learned the difference between a normal encoder and a priority encoder.
- Understood how input priority affects the encoded output.
- Constructed the truth table for a 2:1 Priority Encoder.
- Derived the Boolean expressions for the encoded and validity outputs.
- Implemented the circuit using Verilog HDL.
- Developed a testbench covering all four input combinations.
- Simulated the design using Icarus Verilog.
- Verified the output waveform using GTKWave.
- Strengthened understanding of combinational logic and priority-based encoding.
