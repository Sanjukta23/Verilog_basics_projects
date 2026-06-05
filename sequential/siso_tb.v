module siso_tb;

reg enb,sin,rst,clk;
wire sout;

siso dut (clk,rst,sin,enb,sout);

initial clk = 0;
always #5 clk = ~ clk;

initial 
   begin
	
	{enb,rst,sin} = 0;
	

    $display("Time\tclk\trst\tenb\tsin\tsout\ttemp");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, rst, enb, sin, sout, dut.temp);
	 
	 rst = 1;
	 #10;
	 rst = 0;
	 
	 enb = 0;
    #10;
	 enb = 1;
	 
	 sin = 1'b1; #10;
	 sin = 1'b0; #10;
	 sin = 1'b1; #10;
	 sin = 1'b1; #50;
	  enb = 0;
	 #10;
	 $stop;
	end
endmodule	
    