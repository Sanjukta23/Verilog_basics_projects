module bcd_tb;

reg [3:0] a_tb, b_tb;
reg cin_tb;
wire [3:0] sum_tb;
wire carry_tb;

bcd_adder_behavioural dut (a_tb, b_tb,cin_tb, sum_tb,carry_tb);

initial
   begin
	
	$monitor("the value of a_tb is %b , b_tb is %b , cin_tb is %b and the sum is %b and the carry is %b",a_tb, b_tb,cin_tb, sum_tb,carry_tb);
	 
	 a_tb = 4'b0110;
	 b_tb = 4'b0010;
	 cin_tb = 1'b1;
#10;

   a_tb = 4'b1001;
	 b_tb = 4'b1001;
	 cin_tb = 1'b1;
#10;  

	 $stop;
	 
	 end
endmodule