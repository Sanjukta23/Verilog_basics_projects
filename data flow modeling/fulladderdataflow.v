module fulladderdataflow (input a_fa,
input b_fa,
input cin_fa,
output sum_fa,
output carry_fa);
 
 assign sum_fa = a_fa ^ b_fa ^ cin_fa ;
 assign carry_fa = (a_fa & b_fa ) | (b_fa & cin_fa) | (cin_fa & a_fa);
 
 endmodule