

module halfsubtractorbehavioural_tb;

reg a_tb, b_tb;
wire diff_tb, borrow_tb;

halfsubtractorbehavioural dut (a_tb, b_tb, diff_tb, borrow_tb);

initial
begin

 a_tb = 1; b_tb = 1; #10;
 a_tb = 0; b_tb = 0; #10;
 a_tb = 0; b_tb = 1; #10;
 a_tb = 1; b_tb = 0; #10;
 
 $stop;
end

endmodule
