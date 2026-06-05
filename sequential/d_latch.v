module d_latch (input enb,rst,din, output reg q,qbar);

always @ (*) begin
	
	   if(rst) begin
		  q<=1'b0;
		  qbar<=1'b1; end
		  
		else if(!enb) begin
		  q<=din;
		  qbar<= ~din; end
	end
endmodule