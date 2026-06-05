module sipo_tb;

reg enb,sin,rst,clk;
wire [3:0] pout;

sipo dut (clk,rst,sin,enb,pout);

initial clk = 0;
always #5 clk = ~ clk;

initial 
   begin
	
    $display("Time\tclk\trst\tenb\tsin\tpout\ttemp");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, rst, enb, sin, pout, dut.temp);
	 
	{enb,rst,sin} = 0;
	

	 
	 rst = 1;
	 #10;
	 rst = 0;
    #10;
	 
    enb = 0;
	 
	 sin = 1'b1; #10;
	 sin = 1'b0; #10;
	 sin = 1'b1; #10;
	 sin = 1'b1; #10;
	  enb = 1;
	 #20;
	 $stop;
	end
endmodule	