module mux_2_1_tb;

reg[1:0]d;
reg s;
wire y;
integer i;

mux_2_1 dut (s,d,y);
initial
  begin
    $monitor("The value of s is %d and d is %d and y is %d",s,d,y);
	 
	 s=0;
	 d=2'b00;
	 #1;
	 
	 s=1;
	 d=2'b01;
	 #1;
	 
	 for(i=0;i<8;i=i+1) begin
	  {s,d} = i;
	  #1;
	 end
	 #1;
	 $stop;
  end
endmodule