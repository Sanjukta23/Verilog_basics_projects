module halfadderdataflow (input a,
 input b,
 output sum_ha,
 output carry_ha);
 
 assign sum_ha = a ^ b ;
 assign carry_ha = (a & b) ;
 
 endmodule