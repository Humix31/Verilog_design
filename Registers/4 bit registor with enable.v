module register_4bit (
    input [3:0] D,
    input CLK,
    input EN,
    output reg [3:0] Q
);

always @(posedge CLK)
begin
    if (EN)
        Q <= D;
end

endmodule


