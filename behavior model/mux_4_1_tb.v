module mux_4_1_tb;

reg[3:0]d;
reg [1:0] s;
wire y;
integer i;

mux_4_1 dut (s,d,y);
initial
  begin
    $monitor("The value of s is %d and d is %d and y is %d",s,d,y);
	 
	 
	 
	 for(i=0;i<64;i=i+1) begin
	  
	  {s,d} = i;
	  #1;
	 end
	 #1;
	 $stop;
  end
endmodule