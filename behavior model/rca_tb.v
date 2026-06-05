module rca_tb;

reg [3:0] a_tb, b_tb;
reg cin_tb;
wire [3:0] sum_tb;
wire carry_tb;
integer i;


ripple_carry_adder_4bit dut (a_tb, b_tb,cin_tb, sum_tb,carry_tb);

initial
   begin
	
	$monitor("the value of a_tb is %b , b_tb is %b , cin_tb is %b and the sum is %b and the carry is %b",a_tb, b_tb,cin_tb, sum_tb,carry_tb);
	 
	 a_tb = 4'b0110;
	 b_tb = 4'b1110;
	 cin_tb = 1'b1;
#1;

   a_tb = 4'b0111;
	 b_tb = 4'b1010;
	 cin_tb = 1'b1;
#1; 

 for(i=0;i<512;i=i+1) begin
 #1;
   {a_tb,b_tb,cin_tb} = i[8:0];
	end
#1; 

	 $stop;
	 
	 end
endmodule