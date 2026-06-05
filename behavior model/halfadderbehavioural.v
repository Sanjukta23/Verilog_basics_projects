module halfadderbehavioural (input a,
 input b,
 output reg sum_ha,
 output  reg carry_ha);
 
 always @ (*)
   begin 
	
	 sum_ha = a ^ b ;
	 carry_ha = (a & b) ;
	 
	 end
	 
endmodule