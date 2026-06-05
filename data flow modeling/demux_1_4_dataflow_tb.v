module demux_1_4_dataflow_tb;

reg d;
reg [1:0] s;
wire [3:0] y;
integer i;

demux_1_4_dataflow dut (s,d,y);
initial
  begin
    $monitor("The value of s is %d and d is %d and y is %d",s,d,y);
	 
	 
	 
	 for(i=0;i<8;i=i+1) begin
	  
	  {s,d} = i;
	  #1;
	 end
	 #1;
	 $stop;
  end
endmodule