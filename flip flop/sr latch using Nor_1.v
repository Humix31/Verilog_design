module sr_latch(
    input S, R,
    output Q, Qbar
);

nor_gate N1(R, Qbar, Q);
nor_gate N2(S, Q, Qbar);

endmodule


