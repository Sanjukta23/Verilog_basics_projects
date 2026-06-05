module d_flipflop_tb;

reg enb,din,rst,clk;
wire q,qbar;

d_flipflop dut (enb,rst,clk,din,q,qbar);

initial 
   begin
	{enb,rst,din,clk} = 0;
	end

always #5 clk = ~ clk;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b din=%b q=%b qbar=%b",$time, enb, rst, din, q, qbar);
	 enb = 1;
    rst = 1;
	 #15;
	 rst = 0;
	 din = 1;
	 #10;
	 din = 0; 
	 #10;
	 $stop;
	end
endmodule	
    