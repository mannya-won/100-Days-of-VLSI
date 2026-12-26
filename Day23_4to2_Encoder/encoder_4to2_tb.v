module encoder_4to2_tb;
reg i3;
reg i2;
reg i1;
reg i0;

wire y1;
wire y0;
wire valid;

encoder_4to2 uut(
    .i3(i3),
    .i2(i2),
    .i1(i1),
    .i0(i0),
    .y1(y1),
    .y0(y0),
    .valid(valid)
);

initial begin
    $dumpfile("encoder_4to2.vcd");
    $dumpvars(0, encoder_4to2_tb);

    i3=0; i2=0; i1=0; i0=0;
    #10;
    i3=0; i2=0; i1=0; i0=1;
    #10;
    i3=0; i2=0; i1=1; i0=0;
    #10;
    i3=0; i2=0; i1=1; i0=1;
    #10;
    i3=0; i2=1; i1=0; i0=0;
    #10;
    i3=0; i2=1; i1=0; i0=1;
    #10;
    i3=0; i2=1; i1=1; i0=0;
    #10;
    i3=0; i2=1; i1=1; i0=1;
    #10;
    i3=1; i2=0; i1=0; i0=0;
    #10;
    i3=1; i2=0; i1=0; i0=1;
    #10;
    i3=1; i2=0; i1=1; i0=0;
    #10;
    i3=1; i2=0; i1=1; i0=1;
    #10;
    i3=1; i2=1; i1=0; i0=0;
    #10;
    i3=1; i2=1; i1=0; i0=1;
    #10;
    i3=1; i2=1; i1=1; i0=0;
    #10;
    i3=1; i2=1; i1=1; i0=1;
    #10;

    $finish;
end

endmodule