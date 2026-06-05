module full_subtractor(input A,B,Bin,output diff,borrow);
wire W1,W2,W3,W4,W5;
xor x1(W1,A,B);
xor x2(diff,W1,Bin);
not n1(W2,W1);
not n2(W3,A);
and a1(W4,W2,Bin);
and a2(W5,W3,B);
or o1(borrow,W4,W5);
endmodule