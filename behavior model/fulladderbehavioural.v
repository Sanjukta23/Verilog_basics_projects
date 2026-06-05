module fulladderbehavioural (input a_fa,
input b_fa,
input cin_fa,
output reg sum_fa,
output reg carry_fa);
 
 always @ (*)
   begin 
	
	 sum_fa = a_fa ^ b_fa ^ cin_fa ;
	 carry_fa = (a_fa & b_fa ) | (b_fa & cin_fa) | (cin_fa & a_fa);
	 
	 end
	 
endmodule