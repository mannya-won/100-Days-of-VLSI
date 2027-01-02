module gated_sr_latch(
    input S,
    input R,
    input EN,
    output Q,
    output Qbar
);

wire Sg;
wire Rg;

and (Sg, S, EN);
and (Rg, R, EN);

nor (Q, Rg, Qbar);
nor (Qbar, Sg, Q);

endmodule