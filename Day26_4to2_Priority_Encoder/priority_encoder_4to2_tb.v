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

    for (i=0; i<16; i=i+1) begin
        input_vector = i;
        #10;
    end

    $finish;

end

endmodule