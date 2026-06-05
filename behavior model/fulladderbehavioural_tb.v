module fulladderbehavioural_tb;

reg a_tb, b_tb,cin_tb;
wire sum_tb,carry_tb;

fulladderbehavioural dut (a_tb, b_tb,cin_tb, sum_tb,carry_tb);

initial
   begin
	
	$monitor("the value of a_tb is%b , b_tb is %b , cin_tb is %b and the sum is %b and the carryis %b",a_tb, b_tb,cin_tb, sum_tb,carry_tb);
	 
	 a_tb = 1'b0;
	 b_tb = 1'b0;
	 cin_tb = 1'b0;
	 
	 #10;
	 
	  a_tb = 1'b0;
	 b_tb = 1'b0;
	 cin_tb = 1'b1;
	 
	 #10;
	 
	 a_tb = 1'b0;
	 b_tb = 1'b1;
	 cin_tb = 1'b0;
	 
	 #10; 
	 
	  a_tb = 1'b0;
	 b_tb = 1'b1;
	 cin_tb = 1'b1;
	 
	 #10;
	 
	 a_tb = 1'b1;
	 b_tb = 1'b0;
	 cin_tb = 1'b0;
	 
	 #10; 
	 
	 a_tb = 1'b1;
	 b_tb = 1'b0;
	 cin_tb = 1'b1;
	 
	 #10; 
	 
	 a_tb = 1'b1;
	 b_tb = 1'b1;
	 cin_tb = 1'b0;
	 
	 #10; 
	 
	a_tb = 1'b1;
	 b_tb = 1'b1;
	 cin_tb = 1'b1;
	 
	 #10;  
	 
	 $finish;  
	
	 end
endmodule