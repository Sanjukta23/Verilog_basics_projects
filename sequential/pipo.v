module pipo ( input clk, rst,load,input [3:0] pin, output reg [3:0] pout);

reg [3:0] temp;

always @ ( posedge clk)
  
  begin
	if (rst) begin
	temp <= 4'b 0000;
	pout <= 4'b 0000;
    end
	 else if(load==1) begin
        temp <= pin;        
    end
	else if(load==0) begin
   pout <= temp;         
   end
	

	end
endmodule