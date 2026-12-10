module tb_alu;

reg [3:0] A, B;
reg [2:0] OP;

wire [3:0] Y;

alu_4bit DUT(A, B, OP, Y);

initial begin

    A = 4'd5;
    B = 4'd3;

    OP = 3'b000; #10;
    OP = 3'b001; #10;
    OP = 3'b010; #10;
    OP = 3'b011; #10;
    OP = 3'b100; #10;

    $finish;

end

initial begin
    $monitor("A=%d B=%d OP=%b Y=%d", A, B, OP, Y);
end

endmodule