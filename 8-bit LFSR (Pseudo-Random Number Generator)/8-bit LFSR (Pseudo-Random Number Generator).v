module lfsr_8bit (
    input wire clk,
    input wire reset,
    input wire enable,
    output reg [7:0] lfsr
);
wire feedback;
assign feedback = lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[3];
always @(posedge clk or posedge reset)
    begin
        if (reset)
            lfsr <= 8'b00000001;
        else if (enable)
            lfsr <= {lfsr[6:0], feedback};
    end
endmodule