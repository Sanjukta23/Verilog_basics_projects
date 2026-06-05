module sr_flipflop (input enb,rst,clk,s,r, output reg q,qbar);

always @ (posedge clk or posedge rst) begin

//asynchronous reset
	   if(rst) begin
		  q<=1'b0;
		  qbar<=1'b1; end
	

	else if(enb) begin
	
	//hold
	 if(s==0 && r==0) begin
		  q<=q;
		  qbar<=qbar; end
	//set
	 else if(s==1 && r==0) begin
		  q<=1'b1;
		  qbar<=1'b0; end
  
	// reset
   else if (s == 0 && r == 1) begin
         q <= 1'b0;
         qbar <= 1'b1; end

	//invalid
	else if(s==1 && r==1) begin
		  q<='bx;
		  qbar<='bx; end
	end
end
endmodule