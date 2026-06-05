module full_subtractor_using_half_subtractor(input A_fs,B_fs,Bin_fs, output diff_fs, borrow_fs);
wire W1,W2,W3;
half_subtractor hs1 (.A(A_fs),.B(B_fs),.diff(W1),.borrow(W2));
half_subtractor hs2 (.A(W1),.B(Bin_fs),.diff(diff_fs),.borrow(W3));
or (borrow_fs,W2,W3);
endmodule
