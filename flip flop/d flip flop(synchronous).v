module d_flipflop_sync_reset (
    input D,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK)
begin
    if (RESET)
        Q <= 1'b0;
    else
        Q <= D;
end

endmodule