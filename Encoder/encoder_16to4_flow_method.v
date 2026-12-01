module encoder_16to4_dataflow(
    input [15:0] D,
    output [3:0] Y,
    output V
);

assign Y[3] = |D[15:8];

assign Y[2] = |{D[15:12], D[7:4]};

assign Y[1] = |{D[15:14], D[11:10], D[7:6], D[3:2]};

assign Y[0] = |{D[15], D[13], D[11], D[9],
                 D[7], D[5], D[3], D[1]};

assign V = |D;

endmodule