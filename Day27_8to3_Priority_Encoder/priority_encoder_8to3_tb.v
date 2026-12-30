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

    for (i=0; i<256; i=i+1) begin
        input_vector=i;
        #10;
    end
    
    $finish;

end

endmodule