module demux_1to8_tb;

reg d;
reg s2;
reg s1;
reg s0;

wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;

demux_1to8 uut(
    .d(d),
    .s2(s2),
    .s1(s1),
    .s0(s0),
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
    $dumpfile("demux_1to8.vcd");
    $dumpvars(0, demux_1to8_tb);

    d=0; s2=0; s1=0; s0=0;
    #10;
    d=0; s2=0; s1=0; s0=1;
    #10;
    d=0; s2=0; s1=1; s0=0;
    #10;
    d=0; s2=0; s1=1; s0=1;
    #10;
    d=0; s2=1; s1=0; s0=0;
    #10;
    d=0; s2=1; s1=0; s0=1;
    #10;
    d=0; s2=1; s1=1; s0=0;
    #10;
    d=0; s2=1; s1=1; s0=1;
    #10;
    d=1; s2=0; s1=0; s0=0;
    #10;
    d=1; s2=0; s1=0; s0=1;
    #10;
    d=1; s2=0; s1=1; s0=0;
    #10;
    d=1; s2=0; s1=1; s0=1;
    #10;
    d=1; s2=1; s1=0; s0=0;
    #10;
    d=1; s2=1; s1=0; s0=1;
    #10;
    d=1; s2=1; s1=1; s0=0;
    #10;
    d=1; s2=1; s1=1; s0=1;
    #10;
    
    $finish;
end

endmodule
