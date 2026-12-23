module piso_shift_register (
    input [3:0] P,
    input CLK,
    input LOAD,
    input RESET,
    output reg [3:0] Q,
    output Serial_Out
);

assign Serial_Out = Q[0];

always @(posedge CLK)
begin
    if (RESET)
        Q <= 4'b0000;

    else if (LOAD)
        Q <= P;

    else
        Q <= {1'b0, Q[3:1]};
end

endmodule


