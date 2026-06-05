module t_flipflop (input enb,rst,clk,tin, output reg q,qbar);

always @ (posedge clk or posedge rst) begin

	if(rst) begin
	q<=1'b0;
	qbar<=1'b1; end
	
	 else if(enb) begin
		  
		if(tin==1'b0) begin
		  q<=q;
		  qbar<= qbar; end
		  
		 else if(tin==1'b1) begin
		  q<= ~q;
		  qbar<= ~qbar; end
	end
end
endmodule