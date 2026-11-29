module demux_1to16(
    input D,
    input [3:0] S,
    output reg [15:0] Y
);

always @(*) begin
    Y = 16'b0;

    case(S)
        4'd0: Y[0] = D;
        4'd1: Y[1] = D;
        4'd2: Y[2] = D;
        4'd3: Y[3] = D;
        4'd4: Y[4] = D;
        4'd5: Y[5] = D;
        4'd6: Y[6] = D;
        4'd7: Y[7] = D;
        4'd8: Y[8] = D;
        4'd9: Y[9] = D;
        4'd10: Y[10] = D;
        4'd11: Y[11] = D;
        4'd12: Y[12] = D;
        4'd13: Y[13] = D;
        4'd14: Y[14] = D;
        4'd15: Y[15] = D;
    endcase
end

endmodule