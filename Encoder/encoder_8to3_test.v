module encoder_8to3_test;

reg [7:0] D;

wire [2:0] Y1, Y2;
wire V1, V2;

encoder_8to3_case c1(.D(D), .Y(Y1), .V(V1));

encoder_8to3_dataflow c2(.D(D), .Y(Y2), .V(V2));

integer i;

initial begin

    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, encoder_8to3_test);

    D = 0;
    #10;

    for(i = 0; i < 8; i = i + 1) begin
        D = 8'b1 << i;
        #10;
    end

    $finish;

end

initial begin
    $monitor("D=%b | CASE Y=%b V=%b | DATAFLOW Y=%b V=%b",
             D, Y1, V1, Y2, V2);
end

endmodule