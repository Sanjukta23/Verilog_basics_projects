module ripple_carry_adder (input[3:0] a_rca,input[3:0] b_rca,input Cin,output [3:0] sum_rca,output cout_rca);
wire W1,W2,W3;
full_adder FA1(a_rca[0],b_rca[0],Cin,sum_rca[0],W1);
full_adder FA2(a_rca[1],b_rca[1],W1,sum_rca[1],W2);
full_adder FA3(a_rca[2],b_rca[2],W2,sum_rca[2],W3);
full_adder FA4(a_rca[3],b_rca[3],W3,sum_rca[3],cout_rca);
endmodule