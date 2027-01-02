# Day 30 - Gated SR Latch

## Objective

Design and simulate a Gated SR (Set-Reset) Latch using Verilog HDL.

Understand how an Enable signal controls the operation of an SR latch and verify the Set, Reset, Hold, and Invalid conditions using Icarus Verilog and GTKWave.

## Introduction

A Gated SR Latch is a sequential logic circuit that stores one bit of information.

Unlike a basic SR latch, which responds directly to Set and Reset inputs, a Gated SR Latch includes an additional Enable input that controls when the stored state can change.

This project implements an active-HIGH Gated SR Latch using:

- Two AND gates
- Two cross-coupled NOR gates

### Inputs

- `S` - Set
- `R` - Reset
- `EN` - Enable

### Outputs

- `Q` - Stored output
- `Qbar` - Complementary output during normal operation

The circuit is level-sensitive and does not require a clock edge.

## Working Principle

The Enable signal determines whether the latch responds to Set and Reset inputs.

### When EN = 0

The latch retains its previously stored state regardless of the values of S and R.

### When EN = 1

The latch responds to S and R according to the following conditions:

**Set Condition**

When `S = 1` and `R = 0`:

- Q becomes 1.
- Qbar becomes 0.

**Reset Condition**

When `S = 0` and `R = 1`:

- Q becomes 0.
- Qbar becomes 1.

**Hold Condition**

When `S = 0` and `R = 0`:

- The latch retains its previous state.

**Invalid Condition**

When `S = 1` and `R = 1`:

- Q becomes 0.
- Qbar becomes 0.

This violates the normal complementary relationship between Q and Qbar.

Releasing the invalid condition can produce an unpredictable stored state.

## Truth Table

| EN | S | R | Q (Next State) | Qbar (Next State) | Operation |
|----|---|---|----------------|-------------------|-----------|
| 0 | X | X | Previous Q | Previous Qbar | Hold |
| 1 | 0 | 0 | Previous Q | Previous Qbar | Hold |
| 1 | 0 | 1 | 0 | 1 | Reset |
| 1 | 1 | 0 | 1 | 0 | Set |
| 1 | 1 | 1 | 0 | 0 | Invalid |

Here, `X` indicates that the input can be either 0 or 1 without affecting the stored state when EN is LOW.

## Boolean Equations

The circuit uses two AND gates to generate the gated Set and Reset signals.

### Gated Set

**Sg = S · EN**

### Gated Reset

**Rg = R · EN**

Here, `·` represents the AND operation.

These signals are connected to the cross-coupled NOR gates.

### NOR Gate Equations

**Q = (Rg + Qbar)'**

**Qbar = (Sg + Q)'**

Here:

- `+` represents OR.
- `'` represents NOT.

### Enable Operation

When `EN = 0`:

- Sg = 0
- Rg = 0

Therefore, the NOR latch retains its previous state.

When `EN = 1`:

- Sg = S
- Rg = R

Therefore, the latch responds normally to the Set and Reset inputs.

## Verilog Design Code

**File:** `gated_sr_latch.v`

The circuit is implemented using gate-level modeling with Verilog's built-in `and` and `nor` primitives.

```verilog
module gated_sr_latch(
    input S,
    input R,
    input EN,
    output Q,
    output Qbar
);

wire Sg;
wire Rg;

and (Sg, S, EN);
and (Rg, R, EN);

nor (Q, Rg, Qbar);
nor (Qbar, Sg, Q);

endmodule
```

### Gate-Level Modeling

The AND gates generate the gated control signals.

```verilog
and (Sg, S, EN);
and (Rg, R, EN);
```

The NOR gates implement the memory element using cross-coupled feedback.

```verilog
nor (Q, Rg, Qbar);
nor (Qbar, Sg, Q);
```

The output of each NOR gate is connected to an input of the other NOR gate.

This feedback enables the circuit to retain its stored state.

## Testbench Code

**File:** `gated_sr_latch_tb.v`

```verilog
module gated_sr_latch_tb;

reg S, R, EN;
wire Q, Qbar;

gated_sr_latch uut(
    .S(S),
    .R(R),
    .EN(EN),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

    $dumpfile("gated_sr_latch.vcd");
    $dumpvars(0, gated_sr_latch_tb);

    EN=1; S=1; R=0;
    #10;

    EN=0; S=0; R=1;
    #10;

    EN=1; S=0; R=1;
    #10;

    EN=0; S=1; R=0;
    #10;

    EN=1; S=1; R=0;
    #10;

    EN=1; S=0; R=0;
    #10;

    EN=0; S=1; R=1;
    #10;

    EN=1; S=1; R=1;
    #10;

    $finish;

end

endmodule
```

## Testbench Strategy

The testbench applies a sequence of input combinations to verify the memory behavior of the Gated SR Latch.

Unlike combinational circuits, sequential circuits depend on both the current inputs and the previously stored state.

Therefore, the test cases are arranged to verify state transitions rather than simply applying input combinations in binary order.

### Test Sequence

| Time | EN | S | R | Expected Q | Expected Qbar | Operation |
|------|----|---|---|------------|---------------|-----------|
| 0–10 | 1 | 1 | 0 | 1 | 0 | Set |
| 10–20 | 0 | 0 | 1 | 1 | 0 | Hold |
| 20–30 | 1 | 0 | 1 | 0 | 1 | Reset |
| 30–40 | 0 | 1 | 0 | 0 | 1 | Hold |
| 40–50 | 1 | 1 | 0 | 1 | 0 | Set |
| 50–60 | 1 | 0 | 0 | 1 | 0 | Hold |
| 60–70 | 0 | 1 | 1 | 1 | 0 | Hold |
| 70–80 | 1 | 1 | 1 | 0 | 0 | Invalid |

### Important Test Cases

**Hold with EN = 0**

The latch retains its previous state even when Set or Reset is active.

**Hold with EN = 1**

When both S and R are LOW, the latch retains its previous state.

**Invalid Inputs with EN = 0**

Even when both S and R are HIGH, the latch retains its previous state because the Enable signal is LOW.

**Invalid Inputs with EN = 1**

When EN, S, and R are all HIGH, both Q and Qbar become LOW.

The invalid condition is applied at the end of the testbench to avoid releasing the latch into an unpredictable state.

## Logic Diagram

The logic diagram represents the Gated SR Latch using two AND gates and two cross-coupled NOR gates.

![Logic Diagram](Logic_Diagram.png)

The AND gates generate the gated Set and Reset signals.

The NOR gates form the memory element through cross-coupled feedback connections.

## Simulation Result

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

![Simulation Result](Simulation_Result.png)

### Simulation Observations

- When EN is HIGH, the latch responds to Set and Reset inputs.
- When EN is LOW, the latch retains its previous state.
- During the Set condition, Q becomes HIGH and Qbar becomes LOW.
- During the Reset condition, Q becomes LOW and Qbar becomes HIGH.
- During the Hold condition, the stored state remains unchanged.
- When EN is LOW, even simultaneous HIGH values on S and R do not affect the stored state.
- During the enabled Invalid condition, both outputs become LOW.

The simulation results matched the expected behavior of the Gated SR Latch.

## Comparison with Basic SR Latch

| Feature | Basic NOR SR Latch | Gated SR Latch |
|---------|--------------------|----------------|
| Inputs | S, R | S, R, EN |
| Outputs | Q, Qbar | Q, Qbar |
| Gate Structure | Two NOR gates | Two AND gates and Yes |
| State Retention | Through feedback | Through feedback |
| Clock Edge Required | No | No |
| Memory Storage | 1 bit | 1 bit |

The main improvement is the addition of the Enable signal, which controls when the latch can respond to Set and Reset inputs.

## Learning Outcomes

- Understood the working principle of a Gated SR Latch.
- Learned how an Enable signal controls state changes.
- Understood the difference between basic and gated SR latches.
- Derived the Boolean equations for gated Set and Reset signals.
- Implemented the circuit using AND and NOR gate primitives.
- Used internal wires to connect different logic stages.
- Understood level-sensitive operation.
- Developed a testbench to verify Set, Reset, Hold, and Invalid conditions.
- Learned why sequential circuits require carefully arranged test sequences.
- Simulated the circuit using Icarus Verilog.
- Verified the output waveform using GTKWave.
- Created a logic diagram showing the Enable logic and cross-coupled feedback.

## Conclusion

The Gated SR Latch was successfully designed and simulated using Verilog HDL.

The circuit demonstrated how an Enable signal controls the Set and Reset operations while preserving the memory behavior of a basic SR latch.

The simulation verified that the stored state remains unchanged when Enable is LOW, even if the Set and Reset inputs change.

This project strengthened the understanding of sequential circuits, feedback, and level-sensitive storage elements.

It also provides a foundation for studying D latches and flip-flops.