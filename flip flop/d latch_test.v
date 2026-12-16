// Testbench
module tb_d_latch;

reg D, EN;
wire Q;

d_latch DUT(D, EN, Q);

initial begin

    EN = 0; D = 0; #10;
    EN = 1; D = 1; #10;
    EN = 1; D = 0; #10;
    EN = 0; D = 1; #10;
    EN = 1; D = 1; #10;
    EN = 0; D = 0; #10;

    $finish;

end

initial begin
    $monitor("Time=%0t EN=%b D=%b Q=%b",
              $time, EN, D, Q);
end

endmodule