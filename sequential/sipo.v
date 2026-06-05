module sipo ( input clk, rst, sin,enb, output reg [3:0] pout);

reg [3:0] temp;

always @ ( posedge clk)
  
  begin
	if (rst) begin
	temp <= 4'b 0000;
	pout <= 4'b0000;
    end
	else if(enb==0) begin
	temp <= {sin, temp[3:1]}; 
   pout <= {sin, temp[3:1]};         
   end
	else if(enb==1) begin
        pout <= temp;           
    end

	end
endmodule