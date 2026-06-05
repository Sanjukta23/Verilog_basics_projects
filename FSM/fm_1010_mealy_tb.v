module fm_1010_mealy_tb;

reg clk, rst,din;
wire detected;

fm_1010_mealy dut (clk, rst,din,detected);
initial begin
 { clk, rst,din } =0; end
 


always #5 clk = ~ clk;

initial 
   begin
	$display("Time\t rst\t din\t ps\t ns\t detected");
    $monitor("%0t\t %b\t %b\t %b\t %b\t %b", 
             $time, rst, din, dut.ps, dut.ns, detected);
	rst = 1'b1; #10;
	rst = 1'b0; #10;
din = 1'b1; #10;
din = 1'b0; #10;
din = 1'b1; #10;
din = 1'b0; #10;

din = 0; #20;
$stop; end

	
endmodule