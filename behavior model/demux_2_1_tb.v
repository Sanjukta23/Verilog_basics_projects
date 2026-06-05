module demux_2_1_tb;

reg d;
reg s;
wire [1:0] y;
integer i;

demux_2_1 dut (s,d,y);
initial
  begin
    $monitor("The value of s is %d and d is %d and y is %d",s,d,y);
	 
	 for(i=0;i<4;i=i+1) begin
	  {s,d} = i;
	  #1;
	 end
	 #1;
	 $stop;
  end
endmodule