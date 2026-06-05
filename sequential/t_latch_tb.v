module t_latch_tb;

reg enb,tin,rst;
wire q,qbar;

d_latch dut (enb,rst,tin,q,qbar);

initial 
   begin
	{enb,rst,tin} = 0;
	end

always #5 enb = ~ enb;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b tin=%b q=%b qbar=%b",$time, enb, rst, tin, q, qbar);
    rst = 1;
	 #10;
	 rst = 0;
	 #10;
	 tin = 1;
	 #10;
	 tin = 0; 
	 #10;
	 $stop;
	end
endmodule	
    