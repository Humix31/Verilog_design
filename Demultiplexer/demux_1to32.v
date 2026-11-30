module demux_1to32(
    input D,
    input [4:0] S,
    output reg [31:0] Y
);

always @(*) begin
    Y = 32'b0;

    case(S)
        5'd0:  Y[0] = D;
        5'd1:  Y[1] = D;
        5'd2:  Y[2] = D;
        5'd3:  Y[3] = D;
        5'd4:  Y[4] = D;
        5'd5:  Y[5] = D;
        5'd6:  Y[6] = D;
        5'd7:  Y[7] = D;
        5'd8:  Y[8] = D;
        5'd9:  Y[9] = D;
        5'd10: Y[10] = D;
        5'd11: Y[11] = D;
        5'd12: Y[12] = D;
        5'd13: Y[13] = D;
        5'd14: Y[14] = D;
        5'd15: Y[15] = D;
        5'd16: Y[16] = D;
        5'd17: Y[17] = D;
        5'd18: Y[18] = D;
        5'd19: Y[19] = D;
        5'd20: Y[20] = D;
        5'd21: Y[21] = D;
        5'd22: Y[22] = D;
        5'd23: Y[23] = D;
        5'd24: Y[24] = D;
        5'd25: Y[25] = D;
        5'd26: Y[26] = D;
        5'd27: Y[27] = D;
        5'd28: Y[28] = D;
        5'd29: Y[29] = D;
        5'd30: Y[30] = D;
        5'd31: Y[31] = D;
    endcase
end

endmodule

/*
1:32 DEMUX
One data input
Five select lines
Thirty-two outputs


module demux_1to32(
    input D,
    input [4:0] S,
    output [31:0] Y
);

assign Y = D ? (32'b1 << S) : 32'b0;

endmodule
*/