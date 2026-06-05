module t_flipflop_tb;

reg enb,tin,rst,clk;
wire q,qbar;

t_flipflop dut (enb,rst,clk,tin,q,qbar);

initial 
   begin
	{enb,rst,tin,clk} = 0;
	end

always #5 clk = ~ clk;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b tin=%b q=%b qbar=%b",$time, enb, rst, tin, q, qbar);
	 enb =1;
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
    