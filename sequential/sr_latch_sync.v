module sr_latch_sync (input enb,rst,s,r, output reg q,qbar);

always @ (enb) begin

	if(enb) begin
	
	//synchronous reset
	   if(rst) begin
		  q<=1'b0;
		  qbar<=1'b1; end
	
	//hold
	else if(s==0 && r==0) begin
		  q<=q;
		  qbar<=qbar; end
	
	//set
	else if(s==1 && r==0) begin
		  q<=1'b1;
		  qbar<=1'b0; end
	
	//invalid
	else if(s==1 && r==1) begin
		  q<='bx;
		  qbar<='bx; end
	end
end
endmodule