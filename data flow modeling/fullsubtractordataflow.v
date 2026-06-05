module fullsubtractordataflow (input a_fs,
input b_fs,
input bin_fs,
output diff_fs,
output borrow_fs);

assign diff_fs = a_fs ^ b_fs ^ bin_fs ;
assign borrow_fs = (~a_fs & b_fs ) | (~a_fs & bin_fs) | ( b_fs & bin_fs);

endmodule