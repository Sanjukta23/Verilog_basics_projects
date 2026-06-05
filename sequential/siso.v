module siso ( input clk, rst,sin,enb, output reg sout);

reg [3:0] temp;

always @ ( posedge clk)
  begin
	if (rst) begin
	temp <= 4'b 0000;
	sout <= 0;
    end
	else if(enb) begin
	temp <= {sin, temp[3:1]}; 
   sout <= temp[0];         
   end
end
endmodule