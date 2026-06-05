module half_subtractor(input A,B,output diff,borrow);
wire W1;
xor (diff,A,B);
not (W1,A);
and (borrow,W1,B);
endmodule