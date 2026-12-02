module encoder_32to5_dataflow(
    input [31:0] D,
    output [4:0] Y,
    output V
);

assign Y[4] = |D[31:16];

assign Y[3] = |{D[31:24], D[15:8]};

assign Y[2] = |{D[31:28], D[23:20],
                 D[15:12], D[7:4]};

assign Y[1] = |{D[31:30], D[27:26],
                 D[23:22], D[19:18],
                 D[15:14], D[11:10],
                 D[7:6], D[3:2]};

assign Y[0] = |{D[31], D[29], D[27], D[25],
                 D[23], D[21], D[19], D[17],
                 D[15], D[13], D[11], D[9],
                 D[7], D[5], D[3], D[1]};

assign V = |D;

endmodule