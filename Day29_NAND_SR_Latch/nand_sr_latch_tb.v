module nand_sr_latch_tb;
reg Sbar;
reg Rbar;
wire Q;
wire Qbar;

nand_sr_latch uut(
    .Sbar(Sbar),
    .Rbar(Rbar),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
    
    $dumpfile("nand_sr_latch.vcd");
    $dumpvars(0, nand_sr_latch_tb);

    Sbar=0; Rbar=1;
    #10;
    Sbar=1; Rbar=1;
    #10;
    Sbar=1; Rbar=0;
    #10;
    Sbar=1; Rbar=1;
    #10;
    Sbar=0; Rbar=1;
    #10;
    Sbar=1; Rbar=1;
    #10;
    Sbar=0; Rbar=0;
    #10;

    $finish;

end

endmodule