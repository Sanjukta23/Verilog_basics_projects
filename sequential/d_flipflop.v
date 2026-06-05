module d_flipflop (input enb,rst,clk,din, output reg q,qbar);

always @ (posedge clk or posedge rst) begin
	
	   if(rst) begin
		  q<=1'b0;
		  qbar<=1'b1; end
		  
		else if(enb) begin
		  q<=din;
		  qbar<= ~din; end
	end
endmodule