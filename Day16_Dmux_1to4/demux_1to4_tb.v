module demux_1to4_tb;
reg d;
reg s0;
reg s1;
wire y0;
wire y1;
wire y2;
wire y3;

demux_1to4 uut(
    .d(d),
    .s0(s0),
    .s1(s1),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin
    $dumpfile("demux_1to4.vcd");
    $dumpvars(0, demux_1to4_tb);

    d=0; s1=0; s0=0;
    #10;

    d=0; s1=0; s0=1;
    #10;

    d=0; s1=1; s0=0;
    #10;

    d=0; s1=1; s0=1;
    #10;

    d=1; s1=0; s0=0;
    #10;

    d=1; s1=0; s0=1;
    #10;

    d=1; s1=1; s0=0;
    #10;

    d=1; s1=1; s0=1;
    #10;

    $finish;
end

endmodule