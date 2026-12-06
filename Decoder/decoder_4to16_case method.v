module decoder_4to16_case(
    input [3:0] A,
    output reg [15:0] Y
);

always @(*) begin
    case (A)
        4'd0:  Y = 16'h0001;
        4'd1:  Y = 16'h0002;
        4'd2:  Y = 16'h0004;
        4'd3:  Y = 16'h0008;
        4'd4:  Y = 16'h0010;
        4'd5:  Y = 16'h0020;
        4'd6:  Y = 16'h0040;
        4'd7:  Y = 16'h0080;
        4'd8:  Y = 16'h0100;
        4'd9:  Y = 16'h0200;
        4'd10: Y = 16'h0400;
        4'd11: Y = 16'h0800;
        4'd12: Y = 16'h1000;
        4'd13: Y = 16'h2000;
        4'd14: Y = 16'h4000;
        4'd15: Y = 16'h8000;
        default: Y = 16'h0000;
    endcase
end

endmodule