module full_adder(
    input A,
    input B,
    input Cin,
    output SUM,
    output COUT
);

assign SUM  = A ^ B ^ Cin;
assign COUT = (A & B) | (A & Cin) | (B & Cin);

endmodule


module ripple_carry_adder(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] SUM,
    output COUT
);

wire C1, C2, C3;

full_adder FA0(A[0], B[0], Cin, SUM[0], C1);
full_adder FA1(A[1], B[1], C1,  SUM[1], C2);
full_adder FA2(A[2], B[2], C2,  SUM[2], C3);
full_adder FA3(A[3], B[3], C3,  SUM[3], COUT);

endmodule


module adder_subtractor(
    input [3:0] A,
    input [3:0] B,
    input M,
    output [3:0] RESULT,
    output COUT
);

wire [3:0] B_mod;

assign B_mod = B ^ {4{M}};

ripple_carry_adder RCA(
    A,
    B_mod,
    M,
    RESULT,
    COUT
);

endmodule