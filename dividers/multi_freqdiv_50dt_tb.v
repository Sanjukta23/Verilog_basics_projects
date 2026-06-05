module multi_freqdiv_50dt_tb;

reg clk, rst, enb;
reg [1:0] mode;
wire [3:0] count;
wire f_out;

// Explicitly connecting ports to avoid Hi-Z errors
multi_freqdiv_50dt dut (
    .clk(clk),
    .rst(rst),
    .enb(enb),
    .mode(mode),
    .count(count),
    .f_out(f_out)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    // Initializing inputs to 0 is crucial to avoid 'X' states
    rst = 0; enb = 0; mode = 2'b00;
    
    #1; rst = 1; #10; rst = 0; 
    
    // Test MOD-3
    enb = 1; mode = 2'b00; #150;
    
    // Test MOD-5
    rst = 1; #10; rst = 0;
    mode = 2'b01; #150;

    // Test MOD-7
    rst = 1; #10; rst = 0;
    mode = 2'b10; #150;

    // Test MOD-9
    rst = 1; #10; rst = 0;
    mode = 2'b11; #150;
    
    $finish;
end

initial begin
    $monitor("Time=%0t | Mode=%b | Count=%d | Out=%b", $time, mode, count, f_out);
end

endmodule
