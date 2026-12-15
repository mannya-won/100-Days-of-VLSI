module mux_8to1_tb;
reg i0;
reg i1;
reg i2;
reg i3;
reg i4;
reg i5;
reg i6;
reg i7;
reg s0;
reg s1;
reg s2;
wire y;
mux_8to1 uut(
    .i0(i0),
    .i1(i1),
    .i2(i2),
    .i3(i3),
    .i4(i4),
    .i5(i5),
    .i6(i6),
    .i7(i7),
    .s0(s0),
    .s1(s1),
    .s2(s2),
    .y(y)
);
initial begin
    $dumpfile("mux_8to1.vcd");
    $dumpvars(0, mux_8to1_tb);
    i0=0;
    i1=1;
    i2=0;
    i3=1;
    i4=0;
    i5=1;
    i6=0;
    i7=1;
    s2=0; s1=0; s0=0;
    #10;
    s2=0; s1=0; s0=1;
    #10;
    s2=0; s1=1; s0=0;
    #10;
    s2=0; s1=1; s0=1;
    #10;
    s2=1; s1=0; s0=0;
    #10;
    s2=1; s1=0; s0=1;
    #10;
    s2=1; s1=1; s0=0;
    #10;
    s2=1; s1=1; s0=1;
    #10;
    $finish;
end
endmodule