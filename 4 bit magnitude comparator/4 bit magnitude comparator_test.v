module tb_comparator_4bit;

reg [3:0] A, B;
wire GT, EQ, LT;

comparator_4bit uut (
    .A(A),
    .B(B),
    .GT(GT),
    .EQ(EQ),
    .LT(LT)
);

initial begin
    A = 4'd9;  B = 4'd5;  #10;
    A = 4'd3;  B = 4'd7;  #10;
    A = 4'd6;  B = 4'd6;  #10;
    A = 4'd15; B = 4'd0;  #10;
    $finish;
end

initial begin
    $monitor("A=%d B=%d | GT=%b EQ=%b LT=%b", A, B, GT, EQ, LT);
end

endmodule