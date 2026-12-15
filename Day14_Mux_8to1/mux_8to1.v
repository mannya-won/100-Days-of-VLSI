module mux_8to1(
    input i0,
    input i1,
    input i2,
    input i3,
    input i4,
    input i5,
    input i6,
    input i7,
    input s0,
    input s1,
    input s2,
    output y
);
assign y = (s2==0 && s1==0 && s0==0) ? i0:
(s2==0 && s1==0 && s0==1) ? i1:
(s2==0 && s1==1 && s0==0) ? i2:
(s2==0 && s1==1 && s0==1) ? i3:
(s2==1 && s1==0 && s0==0) ? i4:
(s2==1 && s1==0 && s0==1) ? i5:
(s2==1 && s1==1 && s0==0) ? i6:
i7;
endmodule

