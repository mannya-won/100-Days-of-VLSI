module demux_1to2_tb;
reg d;
reg sel;
wire y0;
wire y1;
demux_1to2 uut(
    .d(d),
    .sel(sel),
    .y0(y0),
    .y1(y1)
);
initial begin
    $dumpfile("demux_1to2.vcd");
    $dumpvars(0, demux_1to2_tb);
    d=0; sel=0;
    #10;
    d=0; sel=1;
    #10;
    d=1; sel=0;
    #10;
    d=1; sel=1;
    #10;
    $finish;
end
endmodule