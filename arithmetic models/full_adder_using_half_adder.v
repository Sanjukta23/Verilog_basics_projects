module full_adder_using_half_adder(input A_fa,B_fa,Cin_fa, output sum_fa, carry_fa);
wire W1,W2,W3;
half_adder ha1 (.A(A_fa),.B(B_fa),.sum(W1),.carry(W2));
half_adder ha2 (.A(W1),.B(Cin_fa),.sum(sum_fa),.carry(W3));
or (carry_Fa,W2,W3);
endmodule
