module demux_4_1 (input [1:0]s, input d,output reg [3:0] y);

always @(*)
   begin
	y = 4'b0000;
	  case(s)
	   2'b00: y[0]=d;
	   2'b01: y[1]=d;
		2'b10: y[2]=d;
		2'b11: y[3]=d;
	   default:begin
		        y[0]=0;y[1]=0;y[2]=0;y[3]=0;
		        end
     endcase
	  

		end

endmodule
