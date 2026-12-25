module encoder_2to1_tb;
reg i1;
reg i0;

wire valid;
wire y;

encoder_2to1 uut(
    .i1(i1),
    .i0(i0),
    .valid(valid),
    .y(y)
);

initial begin
    $dumpfile("encoder_2to1.vcd");
    $dumpvars(0, encoder_2to1_tb);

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