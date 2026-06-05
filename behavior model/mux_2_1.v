module mux_2_1 (input s, input [1:0]d,output reg y);

always @(*)
   begin
	
	  /*case(s)
	   0: y=d[0];
	   1: y=d[1];
	   default:y=0;
     endcase*/
	  if(s)
	    y=d[0];
		else
		 y=d[1];

	end

endmodule
