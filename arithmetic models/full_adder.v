module full_adder(input A,B,Cin,output sum,carry);
wire W1,W2,W3;
xor x1(sum,A,B,Cin);
and a1(W1,A,B);
and a2(W2,B,Cin);
and a3(W3,A,Cin);
or o1(carry,W1,W2);
endmodule