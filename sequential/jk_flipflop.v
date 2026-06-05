module jk_flipflop (input enb,rst,clk,j,k, output reg q,qbar);

always @ (posedge clk or posedge rst) begin

	//asynchronous reset
	if(rst) begin
	q<=1'b0;
	qbar<=1'b1; end
		  
	else if(enb) begin
	//hold
	if(j==0 && k==0) begin
		  q<=q;
		  qbar<=qbar; end
	
	//set
	else if(j==0 && k==1) begin
		  q<=1'b0;
		  qbar<=1'b1; end
	
	//reset
	else if(j==1 && k==0) begin
		  q<=1'b1;
		  qbar<=1'b0; end
		  
	//toggle
	else if(j==1 && k==1) begin
		  q<= ~q;
		  qbar<=~qbar; end
	end
end
endmodule