# Day 18 - 1:2 Decoder

## Objective

Design and simulate a 1:2 Decoder using Verilog and verify its functionality using Icarus Verilog and GTKWave.

## Truth Table

| a | y0 | y1 |
|---|----|----|
| 0 | 1 | 0 |
| 1 | 0 | 1 |

## Logic Used

A 1:2 Decoder is a combinational circuit that converts a single binary input into two output signals.

For each input combination, exactly one output becomes HIGH.

### Selection Logic

- When a = 0, y0 = 1 and y1 = 0.
- When a = 1, y0 = 0 and y1 = 1.

### Boolean Expressions

```verilog
assign y0 = ~a;
assign y1 = a;
```

The output y0 is obtained by inverting input a using a NOT operation.

The output y1 is directly connected to input a without any additional logic operation.

## Circuit Description

A 1:2 Decoder consists of:

- One binary input (a)
- Two outputs (y0, y1)

The circuit uses a NOT gate to generate y0, while y1 receives the input signal directly.

Unlike a Demultiplexer, a basic Decoder does not require a separate data input.

The circuit activates one output corresponding to the binary input value.

## Circuit Diagram

![Circuit Diagram](CIRCUIT_DIAGRAM.png)

## Verilog Design Code

```verilog
module decoder_1to2(
    input a,
    output y0,
    output y1
);

assign y0 = ~a;
assign y1 = a;

endmodule
```

## Testbench Code

```verilog
module decoder_1to2_tb;

reg a;

wire y0;
wire y1;

decoder_1to2 uut(
    .a(a),
    .y0(y0),
    .y1(y1)
);

initial begin

    $dumpfile("decoder_1to2.vcd");
    $dumpvars(0, decoder_1to2_tb);

    a=0;
    #10;

    a=1;
    #10;

    $finish;

end

endmodule
```


## Testbench Strategy

The 1:2 Decoder has one binary input.

Therefore, the total number of possible input combinations is:

2¹ = 2

Both possible input combinations were tested.

### Test Case 1: a = 0

Expected outputs:

- y0 = 1
- y1 = 0

### Test Case 2: a = 1

Expected outputs:

- y0 = 0
- y1 = 1

Since all possible binary input combinations were tested, the testbench provides exhaustive input-combination coverage for this circuit.

## Simulation Results

The design was simulated using Icarus Verilog, and the output waveforms were analyzed using GTKWave.

## Output Waveform

![Output Waveform](OUTPUT_WAVE.png)

### Observations

- When a = 0, y0 becomes HIGH and y1 remains LOW.
- When a = 1, y0 becomes LOW and y1 becomes HIGH.
- Only one output is HIGH at a time.
- The output waveforms match the expected truth table.

The simulation confirms the correct functionality of the 1:2 Decoder.

## Learning Outcomes

- Understood the working principle of a 1:2 Decoder.
- Learned the relationship between binary inputs and decoder outputs.
- Understood the difference between a Decoder and a Demultiplexer.
- Derived Boolean expressions from the truth table.
- Implemented a 1:2 Decoder using Verilog.
- Learned how a NOT gate and direct signal connection can implement a simple Decoder.
- Practiced writing Verilog design and testbenchssible input combinations.
- Verified the output waveforms using GTKWave.
- Strengthened understanding of combinational logic circuits.