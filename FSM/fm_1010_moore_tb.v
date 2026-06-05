module fm_1010_moore_tb;

reg clk, rst,din;
wire detected;

fm_1010_moore dut (clk, rst,din,detected);
initial begin
 { clk, rst,din } =0; end
 


always #5 clk = ~ clk;

initial 
   begin
	rst = 1'b1; #10;
	rst = 1'b0; #10;
din = 1'b1; #10;
din = 1'b0; #10;
din = 1'b1; #10;
din = 1'b0; #10;

din = 0; #20;
$stop; end

	
endmodule