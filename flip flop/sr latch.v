module sr_latch(
    input S,
    input R,
    output reg Q,
    output Qbar
);

always @(*) begin

    if (S == 1'b1 && R == 1'b0)
        Q = 1'b1;

    else if (S == 1'b0 && R == 1'b1)
        Q = 1'b0;

    else if (S == 1'b0 && R == 1'b0)
        Q = Q;

end

assign Qbar = ~Q;

endmodule