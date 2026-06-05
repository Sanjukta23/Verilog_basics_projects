module piso ( input clk, rst,load,input [3:0] pin, output reg sout);

reg [3:0] temp;

always @ ( posedge clk)
  
  begin
	if (rst) begin
	temp <= 4'b 0000;
	 sout <= 0;
    end
	 else if(load==1) begin
        temp <= pin;        
    end
	else if(load==0) begin
	temp <= {1'b0, temp[3:1]}; 
   sout <= temp[0];         
   end
	

	end
endmodule