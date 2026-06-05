module bcd_adder_behavioural(input [3:0]a_bcd,
input [3:0]b_bcd,
input cin_bcd,
output reg [3:0] sum_bcd,
output reg carry_bcd);

reg [4:0] temp;

always @ (*)
   begin
	temp = a_bcd + b_bcd + cin_bcd;
   
   if (temp > 5'd9)
     temp =5'd6 + temp;
	
	sum_bcd = temp[3:0];
   carry_bcd = temp[4];

	end
	
	 endmodule
