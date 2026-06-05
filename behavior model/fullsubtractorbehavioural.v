module fullsubtractorbehavioural (input a_fs,
input b_fs,
input bin_fs,
output reg diff_fs,
output reg borrow_fs);
 
 always @ (*)
   begin 
	
	 diff_fs = a_fs ^ b_fs ^ bin_fs ;
	 borrow_fs = (~a_fs & b_fs ) | (~a_fs & bin_fs) | ( b_fs & bin_fs);
	 
	 end
	 
endmodule