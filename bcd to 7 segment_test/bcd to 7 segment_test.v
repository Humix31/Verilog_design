module bcd_7seg_flow_test;

reg [3:0] BCD;
wire [6:0] SEG;
integer i;

bcd_7seg_dataflow c1(
    .BCD(BCD),
    .SEG(SEG)
);

initial begin
    $monitor("BCD=%d | SEG=%b", BCD, SEG);

    for (i = 0; i < 16; i = i + 1) begin
        BCD = i;
        #10;
    end

    $finish;
end

endmodule