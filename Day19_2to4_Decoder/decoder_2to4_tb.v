module decoder_2to4_tb;

reg a1;
reg a0;

wire y0;
wire y1;
wire y2;
wire y3;

decoder_2to4 uut(
    .a1(a1),
    .a0(a0),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin

    $dumpfile("decoder_2to4.vcd");
    $dumpvars(0, decoder_2to4_tb);

    a1=0; a0=0;
    #10;

    a1=0; a0=1;
    #10;

    a1=1; a0=0;
    #10;

    a1=1; a0=1;
    #10;

    $finish;

end

endmodule