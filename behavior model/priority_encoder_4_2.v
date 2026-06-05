module priority_encoder_4_2 (input [3:0]din,output reg [1:0] y);

always @(*)
   begin
	casex(din)
	4'b0001 : y=2'b00;
	4'b001x : y=2'b01;
   4'b01xx : y=2'b10;
   4'b1xxx : y=2'b11;
   default : y='bx;
	endcase
	end

endmodule