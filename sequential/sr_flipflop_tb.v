module sr_flipflop_tb;

reg enb,s,r,rst,clk;
wire q,qbar;

sr_flipflop dut (enb,rst,clk,s,r,q,qbar);

initial 
   begin
	{enb,rst,clk,s,r} = 0;
	end

always #5 clk = ~ clk;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b s=%b r=%b q=%b qbar=%b",$time, enb, rst, s, r, q, qbar);
	 enb = 1;   
    rst = 1;
	 #10;
	 rst = 0;
    s=0 ; r=0; 
	 #10;
    s=1; r=0; 
	 #10;
	  s=0; r=1; 
	 #10;
	 s=1 ; r=1;
	 #10;
	 $stop;
	end


endmodule