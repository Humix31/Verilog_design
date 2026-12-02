module encoder_32to5_case(
    input [31:0] D,
    output reg [4:0] Y,
    output reg V
);

always @(*) begin
    case (D)
        32'h00000001: begin Y = 5'd0;  V = 1; end
        32'h00000002: begin Y = 5'd1;  V = 1; end
        32'h00000004: begin Y = 5'd2;  V = 1; end
        32'h00000008: begin Y = 5'd3;  V = 1; end
        32'h00000010: begin Y = 5'd4;  V = 1; end
        32'h00000020: begin Y = 5'd5;  V = 1; end
        32'h00000040: begin Y = 5'd6;  V = 1; end
        32'h00000080: begin Y = 5'd7;  V = 1; end
        32'h00000100: begin Y = 5'd8;  V = 1; end
        32'h00000200: begin Y = 5'd9;  V = 1; end
        32'h00000400: begin Y = 5'd10; V = 1; end
        32'h00000800: begin Y = 5'd11; V = 1; end
        32'h00001000: begin Y = 5'd12; V = 1; end
        32'h00002000: begin Y = 5'd13; V = 1; end
        32'h00004000: begin Y = 5'd14; V = 1; end
        32'h00008000: begin Y = 5'd15; V = 1; end
        32'h00010000: begin Y = 5'd16; V = 1; end
        32'h00020000: begin Y = 5'd17; V = 1; end
        32'h00040000: begin Y = 5'd18; V = 1; end
        32'h00080000: begin Y = 5'd19; V = 1; end
        32'h00100000: begin Y = 5'd20; V = 1; end
        32'h00200000: begin Y = 5'd21; V = 1; end
        32'h00400000: begin Y = 5'd22; V = 1; end
        32'h00800000: begin Y = 5'd23; V = 1; end
        32'h01000000: begin Y = 5'd24; V = 1; end
        32'h02000000: begin Y = 5'd25; V = 1; end
        32'h04000000: begin Y = 5'd26; V = 1; end
        32'h08000000: begin Y = 5'd27; V = 1; end
        32'h10000000: begin Y = 5'd28; V = 1; end
        32'h20000000: begin Y = 5'd29; V = 1; end
        32'h40000000: begin Y = 5'd30; V = 1; end
        32'h80000000: begin Y = 5'd31; V = 1; end

        default: begin
            Y = 5'd0;
            V = 0;
        end
    endcase
end

endmodule