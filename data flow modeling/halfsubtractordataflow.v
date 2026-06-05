module halfsubtractordataflow (input a,
 input b,
 output  diff_hs,
 output  borrow_hs);
 
assign diff_hs = a ^ b ;
assign borrow_hs = ~a & b ;
	 
endmodule