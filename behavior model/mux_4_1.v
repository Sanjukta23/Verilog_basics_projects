module mux_4_1 (input [1:0]s, input [3:0]d,output reg y);

always @(*)
   begin
	
	  case(s)
	   2'b00: y=d[0];
	   2'b01: y=d[1];
		2'b10: y=d[2];
		2'b11: y=d[3];
	   default:y=0;
     endcase
	  
	  /*
	  if(s==2'b00)
	    y=d[0];
		else 
		 if(s==2'b01)
		 y=d[1];
      else 
		 if(s==2'b10)
		y=d[2];
		else
		y=d[3];*/

		end

endmodule
