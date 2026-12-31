# Day 28 - NOR-Based SR Latch

## Objective

Design and simulate a NOR-based SR (Set-Reset) Latch using Verilog HDL.

Understand the basic concept of sequential circuits, cross-coupled feedback, and memory behavior.

Verify the Set, Reset, Hold, and Invalid conditions using Icarus Verilog and GTKWave.

## Introduction

An SR Latch is a basic sequential logic circuit capable of storing one bit of information.

Unlike combinational circuits, where outputs depend only on the current inputs, sequential circuits can retain information about their previous state.

An SR latch uses feedback connections to maintain its stored value.

This project implements an active-HIGH SR latch using two cross-coupled NOR gates.

The circuit consists of:

- Two inputs: `S` (Set) and `R` (Reset)
- Two outputs: `Q` and `Qbar`
- Two cross-coupled NOR gates

The basic NOR-based SR latch does not require a clock signal.

## Working Principle

The SR latch operates according to the following conditions:

### Set Condition

When `S = 1` and `R = 0`:

- `Q = 1`
- `Qbar = 0`

The latch stores a logic HIGH.

### Reset Condition

When `S = 0` and `R = 1`:

- `Q = 0`
- `Qbar = 1`

The latch stores a logic LOW.

### Hold Condition

When `S = 0` and `R = 0`:

- The latch retains its previously stored state.
- The feedback connections maintain the existing output values.

### Invalid Condition

When `S = 1` and `R = 1`:

- `Q = 0`
- `Qbar = 0`

Both outputs become LOW, violating their normal complementary relationship.

When both inputs return LOW simultaneously, the resulting stored state may be unpredictable.

Therefore, this input condition is considered invalid.

## Truth Table

| S | R | Q (Next State) | Qbar (Next State) | Operation |
|---|---|----------------|-------------------|-----------|
| 0 | 0 | Previous Q | Previous Qbar | Hold |
| 0 | 1 | 0 | 1 | Reset |
| 1 | 0 | 1 | 0 | Set |
| 1 | 1 | 0 | 0 | Invalid |

## Boolean Equations

The SR latch is constructed using two cross-coupled NOR gates.

The Boolean equations are:

**Q = (R + Qbar)'**

**Qbar = (S + Q)'**

Here:

- `+` represents the OR operation.
- `'` represents the NOT operation.

The output of each NOR gate is connected to an input of the other NOR gate.

This feedback allows the circuit to retain its previous state when both inputs are LOW.

## Logic Diagram

The logic diagram represents the NOR-based SR latch using two cross-coupled NOR gates.

![NOR-Based SR Latch Logic Diagram](Logic_Diagram.png)

The feedback connections allow the latch to retain its previous state.

## Verilog Design Code

**File:** `nor_sr_latch.v`

The circuit is implemented using gate-level modeling with Verilog's built-in `nor` primitive.

```verilog
module nor_sr_latch(
    input S,
    input R,
    output Q,
    output Qbar
);

nor (Q, R, Qbar);
nor (Qbar, S, Q);

endmodule
```

### Gate-Level Modeling

In Verilog, the NOR gate primitive follows the syntax:

```verilog
nor (output, input1, input2);
```

The output is specified first, followed by the input signals.

In this design, the two NOR gates are cross-coupled to create feedback.

## Testbench Code

**File:** `nor_sr_latch_tb.v`

```verilog
module nor_sr_latch_tb;

reg S, R;
wire Q, Qbar;

nor_sr_latch uut(
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

    $dumpfile("nor_sr_latch.vcd");
    $dumpvars(0, nor_sr_latch_tb);

    S=1; R=0;
    #10;

    S=0; R=0;
    #10;

    S=0; R=1;
    #10;

    S=0; R=0;
    #10;

    S=1; R=0;
    #10;

    S=0; R=0;
    #10;

    S=1; R=1;
    #10;

    $finish;

end

endmodule
```

## Testbench Strategy

The testbench applies a sequence of input combinations to observe the memory behavior of the SR latch.

Unlike combinational circuits, the SR latch output depends on its previously stored state.

Therefore, the testbench includes repeated Hold conditions after Set and Reset operations.

### Test Sequence

| Time | S | R | Expected Q | Expected Qbar | Operation |
|------|---|---|------------|---------------|-----------|
| 0–10 | 1 | 0 | 1 | 0 | Set |
| 10–20 | 0 | 0 | 1 | 0 | Hold |
| 20–30 | 0 | 1 | 0 | 1 | Reset |
| 30–40 | 0 | 0 | 0 | 1 | Hold |
| 40–50 | 1 | 0 | 1 | 0 | Set |
| 50–60 | 0 | 0 | 1 | 0 | Hold |
| 60–70 | 1 | 1 | 0 | 0 | Invalid |

The invalid condition is applied at the end of the testbench to avoid releasing the latch into an unpredictable state.


## Simulation Result

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

![NOR-Based SR Latch Simulation Result](Simulation_Result.png)

### Simulation Observations

- During the Set condition, `Q` becomes HIGH and `Qbar` becomes LOW.
- During the Reset condition, `Q` becomes LOW and `Qbar` becomes HIGH.
- During the Hold condition, both outputs retain their previous values.
- During the Invalid condition, both outputs become LOW.
- The output waveform demonstrates the memory behavior of the SR latch.

The simulation results matched the expected truth table.

## Learning Outcomes

- Understood the difference between combinational and sequential circuits.
- Learned the working principle of an SR latch.
- Understood the Set, Reset, Hold, and Invalid conditions.
- Learned how cross-coupled feedback enables memory behavior.
- Derived the Boolean equations for a NOR-based SR latch.
- Implemented the circuit using Verilog gate-level modeling.
- Learned the syntax of the built-in `nor` primitive.
- Developed a testbench to observe state retention.
- Simulated the circuit using Icarus Verilog.
- Verified the output waveform using GTKWave.
- Created a logic diagram showing the cross-coupled NOR gates.

## Conclusion

The NOR-based SR Latch was successfully designed and simulated using Verilog HDL.

The circuit demonstrated Set, Reset, and Hold operations through cross-coupled NOR gate feedback.

The simulation also demonstrated the invalid condition when both Set and Reset inputs were HIGH.

This project introduced the fundamental concept of memory in sequential circuits and provides a foundation for understanding more advanced storage elements such as gated latches and flip-flops.
