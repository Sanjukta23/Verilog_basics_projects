module fullsubtractorbehavioural_tb;

reg a_tb,b_tb,bin_tb;
wire diff_tb,borrow_tb;

fullsubtractorbehavioural dut (a_tb, b_tb, bin_tb, diff_tb,borrow_tb);

initial
   begin
	
	$monitor("the value of a_tb is %b , b_tb is %b , bin_tb is %b and the difference is %b and the borrow is %b",a_tb, b_tb,bin_tb, diff_tb,borrow_tb);
	 
	 a_tb = 1'b0;
	 b_tb = 1'b0;
	 bin_tb = 1'b0;
	 
	 #10;
	 
	 a_tb = 1'b0;
	 b_tb = 1'b0;
	 bin_tb = 1'b1;
	 
	 #10;
	 
	 a_tb = 1'b0;
	 b_tb = 1'b1;
	 bin_tb = 1'b0;
	 
	 #10; 
	 
	 a_tb = 1'b0;
	 b_tb = 1'b1;
	 bin_tb = 1'b1;
	 
	 #10;
	 
	 a_tb = 1'b1;
	 b_tb = 1'b0;
	 bin_tb = 1'b0;
	 
	 #10; 
	 
	 a_tb = 1'b1;
	 b_tb = 1'b0;
	 bin_tb = 1'b1;
	 
	 #10; 
	 
	 a_tb = 1'b1;
	 b_tb = 1'b1;
	 bin_tb = 1'b0;
	 
	 #10; 
	 
	 a_tb = 1'b1;
	 b_tb = 1'b1;
	 bin_tb = 1'b1;
	 
	 #10;  
	 
	 $finish;  
	
	 end
endmodule