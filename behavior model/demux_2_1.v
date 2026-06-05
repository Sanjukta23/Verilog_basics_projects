module demux_2_1 (input s, input d,output reg[1:0] y);

always @(*)
   begin
	
	  case(s)
	   0: begin
		   y[0]=d;
		   y[1]=0;
			end
	   1: begin
		   y[0]=0;
		   y[1]=d;
			end
	   default:y=0;
     endcase
	  
	end

endmodule
