module d_flipflop1 (
    input D,
    input CLK,
    input RESET,
    output reg Q
);

always @(posedge CLK or posedge RESET)
begin
    if (RESET)
        Q <= 1'b0;
    else
        Q <= D;
end

endmodule