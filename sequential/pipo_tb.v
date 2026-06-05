module pipo_tb;

reg load,rst,clk;
reg [3:0] pin;
wire [3:0] pout;

pipo dut (clk,rst,load,pin,pout);

initial clk = 0;
always #5 clk = ~ clk;

initial 
   begin
	
    $display("Time\tclk\trst\tload\tpin\tpout\ttemp");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, rst, load, pin, pout, dut.temp);
	 
	{clk,rst,load,pin} = 0;
	

	 
	 rst = 1;
	 #10;
	 rst = 0;
    #10;
	 
	 pin = 4'b1101; 
	 
	 load = 1'b1; #30;
	 
	 load = 1'b0;
	 
	 #10;
	 $stop;
	end
endmodule	