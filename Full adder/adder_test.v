module tb_adder_4bit;

reg [3:0] A, B;
wire [3:0] SUM;
wire COUT;

adder_4bit uut(
    .A(A),
    .B(B),
    .SUM(SUM),
    .COUT(COUT)
);

initial begin
    A = 4'd5;  B = 4'd3;  #10;
    A = 4'd15; B = 4'd1;  #10;
    A = 4'd7;  B = 4'd8;  #10;
    A = 4'd9;  B = 4'd6;  #10;
    $finish;
end

initial begin
    $monitor("A=%d B=%d | COUT=%b SUM=%b", A, B, COUT, SUM);
end

endmodule