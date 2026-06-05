module srasync_latch_tb;

reg enb,s,r,rst;
wire q,qbar;

sr_latch_async dut (enb,rst,s,r,q,qbar);

initial 
   begin
	{enb,rst,s,r} = 0;
	end

always #5 enb = ~ enb;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b s=%b r=%b q=%b qbar=%b",$time, enb, rst, s, r, q, qbar);
    rst = 1;
	 #10;
	 rst = 0;
    s=0 ; r=0; 
	 #10;
    s=1; r=0; 
	 #10;
	 s=1 ; r=1;
	 #10;
	 $stop;
	end


endmodule