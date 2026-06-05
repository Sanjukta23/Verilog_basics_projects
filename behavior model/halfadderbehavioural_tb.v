

`timescale 1ns/1ps

module halfadderbehavioural_tb;

reg a_tb, b_tb;
wire sum_tb, carry_tb;

halfadderbehavioural dut (a_tb, b_tb, sum_tb, carry_tb);

initial
begin
 a_tb = 0; b_tb = 0; #1;
 a_tb = 0; b_tb = 1; #1;
 a_tb = 1; b_tb = 0; #1;
 a_tb = 1; b_tb = 1; #1;

 $stop;
end

endmodule
