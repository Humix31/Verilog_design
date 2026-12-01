module encoder_8to3_case(
    input [7:0] D,
    output reg [2:0] Y,
    output reg V
);

always @(*) begin

    Y = 3'b000;
    V = 1'b0;

    case(D)
        8'b00000001: begin Y = 3'b000; V = 1; end
        8'b00000010: begin Y = 3'b001; V = 1; end
        8'b00000100: begin Y = 3'b010; V = 1; end
        8'b00001000: begin Y = 3'b011; V = 1; end
        8'b00010000: begin Y = 3'b100; V = 1; end
        8'b00100000: begin Y = 3'b101; V = 1; end
        8'b01000000: begin Y = 3'b110; V = 1; end
        8'b10000000: begin Y = 3'b111; V = 1; end
    endcase

end

endmodule