module decoder_4to16_dataflow(
    input [3:0] A,
    output [15:0] Y
);

assign Y = 16'b1 << A;

endmodule