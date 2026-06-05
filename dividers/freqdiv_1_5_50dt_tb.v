module freqdiv_1_5_50dt_tb;

reg clk, rst, enb;
wire f_1_5;

// Explicitly connecting ports to avoid Hi-Z errors
freqdiv_1_5_50dt dut (
    .clk(clk),
    .rst(rst),
    .enb(enb),
    .f_1_5(f_1_5)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
$monitor("Time=%0t | rst=%b | enb=%b | f_out=%b", $time, rst, enb, f_1_5);
    // Initializing inputs to 0 is crucial to avoid 'X' states
    rst = 1; enb = 0; 
    
    #15;rst = 0; 
    
    enb = 1;  #200;
	 enb = 0;
	 #20; $finish;
	 end
endmodule