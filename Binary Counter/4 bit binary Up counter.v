module binary_up_counter (
    input CLK,
    input RESET,
    output reg [3:0] COUNT);
    always @(posedge CLK)
    begin
        if (RESET)
            COUNT <= 4'b0000;
        else
            COUNT <= COUNT + 1'b1;
    end
endmodule


