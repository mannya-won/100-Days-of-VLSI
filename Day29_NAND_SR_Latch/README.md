# Day 29 - NAND-Based SR Latch

## Objective

Design and simulate a NAND-based SR (Set-Reset) Latch using Verilog HDL.

Understand active-LOW inputs, cross-coupled feedback, and memory behavior in sequential circuits.

Verify the Set, Reset, Hold, and Invalid conditions using Icarus Verilog and GTKWave.

## Introduction

An SR Latch is a basic sequential logic circuit capable of storing one bit of information.

Unlike combinational circuits, sequential circuits can retain information about their previous state.

An SR latch uses feedback connections to maintain its stored value.

This project implements an active-LOW SR latch using two cross-coupled NAND gates.

The circuit consists of:

- Two inputs: `Sbar` (Active-LOW Set) and `Rbar` (Active-LOW Reset)
- Two outputs: `Q` and `Qbar`
- Two cross-coupled NAND gates

The basic NAND-based SR latch does not require a clock signal.

## Working Principle

The NAND-based SR latch operates using active-LOW inputs.

This means the Set and Reset operations are activated when their corresponding inputs are LOW.

### Set Condition

When `Sbar = 0` and `Rbar = 1`:

- `Q = 1`
- `Qbar = 0`

The latch stores a logic HIGH.

### Reset Condition

When `Sbar = 1` and `Rbar = 0`:

- `Q = 0`
- `Qbar = 1`

The latch stores a logic LOW.

### Hold Condition

When `Sbar = 1` and `Rbar = 1`:

- The latch retains its previously stored state.
- The cross-coupled feedback connections maintain the existing output values.

### Invalid Condition

When `Sbar = 0` and `Rbar = 0`:

- `Q = 1`
- `Qbar = 1`

Both outputs become HIGH, violating their normal complementary relationship.

When both inputs return HIGH simultaneously, the resulting stored state may be unpredictable.

Therefore, this input condition is considered invalid.

## Truth Table

| Sbar | Rbar | Q (Next State) | Qbar (Next State) | Operation |
|------|------|----------------|-------------------|-----------|
| 0    | 0    | 1              | 1                 | Invalid   |
| 0    | 1    | 1              | 0                 | Set       |
| 1    | 0    | 0              | 1                 | Reset     |
| 1    | 1    | Previous Q     | Previous Qbar     | Hold      |

## Boolean Equations

The NAND-based SR latch is constructed using two cross-coupled NAND gates.

The Boolean equations are:

**Q = (Sbar · Qbar)'**

**Qbar = (Rbar · Q)'**

Here:

- `·` represents the AND operation.
- `'` represents the NOT operation.

The output of each NAND gate is connected to an input of the other NAND gate.

This feedback allows the circuit to retain its previous state when both inputs are HIGH.

## Comparison with NOR-Based SR Latch

| Feature | NOR-Based SR Latch | NAND-Based SR Latch |
|---------|--------------------|---------------------|
| Gate Type | NOR | NAND |
| Input Activation | Active-HIGH | Active-LOW |
| Set Condition | S=1, R=0 | Sbar=0, Rbar=1 |
| Reset Condition | S=0, R=1 | Sbar=1, Rbar=0 |
| Hold Condition | S=0, R=0 | Sbar=1, Rbar=1 |
| Invalid Condition | S=1, R=1 | Sbar=0, Rbar=0 |
| Clock Required | No | No |
| Memory Storage | 1 bit | 1 bit |

Both implementations use cross-coupled feedback to store one bit of information.

The main difference is the polarity of their control inputs.

## Verilog Design Code

**File:** `nand_sr_latch.v`

The circuit is implemented using gate-level modeling with Verilog's built-in `nand` primitive.

```verilog
module nand_sr_latch(
    input Sbar,
    input Rbar,
    output Q,
    output Qbar
);

nand(Q, Sbar, Qbar);
nand(Qbar, Rbar, Q);

endmodule
```

### Gate-Level Modeling

In Verilog, the NAND gate primitive follows the syntax:

```verilog
nand (output, input1, input2);
```

The output is specified first, followed by the input signals.

In this design, the two NAND gates are cross-coupled to create feedback.

The same Boolean equations can also be represented using continuous assignments:

```verilog
assign Q = ~(Sbar & Qbar);
assign Qbar = ~(Rbar & Q);
```

However, gate-level modeling was used in this project to explicitly represent the NAND gate connections.

## Testbench Code

**File:** `nand_sr_latch_tb.v`

```verilog
module nand_sr_latch_tb;

reg Sbar;
reg Rbar;

wire Q;
wire Qbar;

nand_sr_latch uut(
    .Sbar(Sbar),
    .Rbar(Rbar),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

    $dumpfile("nand_sr_latch.vcd");
    $dumpvars(0, nand_sr_latch_tb);

    Sbar=0; Rbar=1;
    #10;

    Sbar=1; Rbar=1;
    #10;

    Sbar=1; Rbar=0;
    #10;

    Sbar=1; Rbar=1;
    #10;

    Sbar=0; Rbar=1;
    #10;

    Sbar=1; Rbar=1;
    #10;

    Sbar=0; Rbar=0;
    #10;

    $finish;

end

endmodule
```

## Testbench Strategy

The testbench applies a sequence of input combinations to observe the memory behavior of the NAND-based SR latch.

Unlike combinational circuits, the SR latch output depends on its previously stored state.

Therefore, the testbench includes repeated Hold conditions after Set and Reset operations.

### Test Sequence

| Time | Sbar | Rbar | Expected Q | Expected Qbar | Operation |
|------|------|------|------------|---------------|-----------|
| 0–10 | 0 | 1 | 1 | 0 | Set |
| 10–20 | 1 | 1 | 1 | 0 | Hold |
| 20–30 | 1 | 0 | 0 | 1 | Reset |
| 30–40 | 1 | 1 | 0 | 1 | Hold |
| 40–50 | 0 | 1 | 1 | 0 | Set |
| 50–60 | 1 | 1 | 1 | 0 | Hold |
| 60–70 | 0 | 0 | 1 | 1 | Invalid |

The invalid condition is applied at the end of the testbench to avoid releasing the latch into an unpredictable state.

## Logic Diagram

The logic diagram represents the NAND-based SR latch using two cross-coupled NAND gates.

![NAND-Based SR Latch Logic Diagram](Logic_Diagram.png)

The circuit contains:

- Two NAND gates
- Active-LOW Set and Reset inputs
- Two outputs: `Q` and `Qbar`
- Cross-coupled feedback connections

The feedback connections allow the latch to retain its previous state.

## Simulation Result

The design was simulated using Icarus Verilog, and the output waveform was analyzed using GTKWave.

![NAND-Based SR Latch Simulation Result](Simulation_Result.png)

### Simulation Observations

- During the Set condition, `Q` becomes HIGH and `Qbar` becomes LOW.
- During the Reset condition, `Q` becomes LOW and `Qbar` becomes HIGH.
- During the Hold condition, both outputs retain their previous values.
- During the Invalid condition, both outputs become HIGH.
- The output waveform demonstrates the memory behavior of the NAND-based SR latch.

The simulation results matched the expected truth table.

## Learning Outcomes

- Understood the working principle of a NAND-based SR latch.
- Learned the difference between active-HIGH and active-LOW inputs.
- Understood the Set, Reset, Hold, and Invalid conditions.
- Compared NOR-based and NAND-based SR latches.
- Learned how cross-coupled feedback enables memory behavior.
- Derived the Boolean equations for a NAND-based SR latch.
- Implemented the circuit using Verilog gate-level e difference between gate-level modeling and dataflow modeling.
- Developed a testbench to observe state retention.
- Simulated the circuit using Icarus Verilog.
- Verified the output waveform using GTKWave.
- Created a logic diagram showing the cross-coupled NAND gates.

## Conclusion

The NAND-based SR Latch was successfully designed and simulated using Verilog HDL.

The circuit demonstrated Set, Reset, and Hold operations through cross-coupled NAND gate feedback.

The simulation also demonstrated the invalid condition when both active-LOW inputs were LOW.

This project strengthened the understanding of sequential logic, active-LOW control signals, and memory behavior.

It also provided a comparison between NOR-based and NAND-based SR latch implementations.