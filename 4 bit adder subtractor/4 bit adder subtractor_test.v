module tb_adder_subtractor;

reg [3:0] A;
reg [3:0] B;
reg M;

wire [3:0] RESULT;
wire COUT;

adder_subtractor DUT(A, B, M, RESULT, COUT);

initial begin
    // Addition: 3 + 1 = 4
    A = 4'b0011;
    B = 4'b0001;
    M = 1'b0;
    #10;

    // Addition: 5 + 3 = 8
    A = 4'b0101;
    B = 4'b0011;
    M = 1'b0;
    #10;

    // Subtraction: 5 - 3 = 2
    A = 4'b0101;
    B = 4'b0011;
    M = 1'b1;
    #10;

    // Subtraction: 3 - 5 = -2
    A = 4'b0011;
    B = 4'b0101;
    M = 1'b1;
    #10;

    $finish;
end

initial begin
    $monitor("A=%b B=%b M=%b RESULT=%b COUT=%b",
              A, B, M, RESULT, COUT);
end

endmodule