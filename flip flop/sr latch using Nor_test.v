module tb_sr_latch;

reg S, R;
wire Q, Qbar;

sr_latch DUT(S, R, Q, Qbar);

initial begin

    S = 0; R = 1; #10;
    S = 1; R = 0; #10;
    S = 0; R = 0; #10;
    S = 0; R = 1; #10;
    S = 0; R = 0; #10;

    $finish;

end

initial begin
    $monitor("Time=%0t S=%b R=%b Q=%b Qbar=%b",
              $time, S, R, Q, Qbar);
end

endmodule