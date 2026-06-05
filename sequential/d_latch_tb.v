module d_latch_tb;

reg enb,din,rst;
wire q,qbar;

d_latch dut (enb,rst,din,q,qbar);

initial 
   begin
	{enb,rst,din} = 0;
	end

always #5 enb = ~ enb;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b din=%b q=%b qbar=%b",$time, enb, rst, din, q, qbar);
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
    