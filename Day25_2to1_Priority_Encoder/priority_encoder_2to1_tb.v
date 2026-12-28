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