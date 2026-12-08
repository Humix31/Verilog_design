module adder_4bit(
    input [3:0] A,
    input [3:0] B,
    output [3:0] SUM,
    output COUT
);

wire C1, C2, C3;

full_adder FA0(A[0], B[0], 1'b0, SUM[0], C1);
full_adder FA1(A[1], B[1], C1,   SUM[1], C2);
full_adder FA2(A[2], B[2], C2,   SUM[2], C3);
full_adder FA3(A[3], B[3], C3,   SUM[3], COUT);

endmodule