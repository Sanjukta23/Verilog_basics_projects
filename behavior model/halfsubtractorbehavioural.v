
module halfsubtractorbehavioural (input a,
 input b,
 output reg diff_hs,
 output  reg borrow_hs);
 
 always @ (*)
   begin 
	
	 diff_hs = a ^ b ;
	 borrow_hs = ~a & b ;
	 
	 end
	 
endmodule