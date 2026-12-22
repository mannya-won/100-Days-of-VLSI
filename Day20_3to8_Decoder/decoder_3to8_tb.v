module decoder_3to8_tb;

reg a2;
reg a1;
reg a0;

wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;

decoder_3to8 uut(
    .a2(a2),
    .a1(a1),
    .a0(a0),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3),
    .y4(y4),
    .y5(y5),
    .y6(y6),
    .y7(y7)
);

initial begin

    $dumpfile("decoder_3to8.vcd");
    $dumpvars(0, decoder_3to8_tb);

    a2=0; a1=0; a0=0;
    #10;
    a2=0; a1=0; a0=1;
    #10;
    a2=0; a1=1; a0=0;
    #10;
    a2=0; a1=1; a0=1;
    #10;
    a2=1; a1=0; a0=0;
    #10;
    a2=1; a1=0; a0=1;
    #10;
    a2=1; a1=1; a0=0;
    #10;
    a2=1; a1=1; a0=1;
    #10;

    $finish;

end

endmodule