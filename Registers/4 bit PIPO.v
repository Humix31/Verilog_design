module pipo_register (
    input [3:0] D,
    input CLK,
    input EN,
    input RESET,
    output reg [3:0] Q
);

    always @(posedge CLK)
    begin
        if (RESET)
            Q <= 4'b0000;

        else if (EN)
            Q <= D;
    end

endmodule

