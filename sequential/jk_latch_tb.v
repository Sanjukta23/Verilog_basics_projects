module jk_latch_tb;

reg enb,j,k,rst;
wire q,qbar;
integer i;

jk_latch dut (enb,rst,j,k,q,qbar);

initial 
   begin
	{enb,rst,j,k} = 0;
	end

always #5 enb = ~ enb;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b j=%b k=%b q=%b qbar=%b",$time, enb, rst, j, k, q, qbar);
    rst = 1;
	 #10;
	 rst = 0;
	 #10;
    for (i=0;i<4;i=i+1) begin
	 #5;
	 {j,k} = i; end
	 
	
	 #10;
$stop;
end
endmodule