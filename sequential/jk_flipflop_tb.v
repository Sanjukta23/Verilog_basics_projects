module jk_flipflop_tb;

reg enb,j,k,rst,clk;
wire q,qbar;
integer i;

jk_flipflop dut (enb,rst,clk,j,k,q,qbar);

initial 
   begin
	{enb,rst,j,k,clk} = 0;
	end

always #5 clk = ~ clk;
	
initial 
   begin
	 $monitor("time=%0t enb=%b rst=%b j=%b k=%b q=%b qbar=%b",$time, enb, rst, j, k, q, qbar);
	 enb =1;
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