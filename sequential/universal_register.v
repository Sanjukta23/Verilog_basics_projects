module universal_register ( input clk, rst,load,shift, sin,input [3:0] pin,input [1:0] mode,output[3:0] pout,output sout);

reg [3:0] temp;

always @ ( posedge clk)
  
  begin
	if (rst) begin
	temp <= 4'b 0000;
	end

	else begin

	case(mode)
	2'b00: begin
			if(shift)
			  temp <= {sin, temp[3:1]}; end

   2'b01: begin
			if(shift)
			  temp <= {sin, temp[3:1]}; end

	2'b10: begin
			if(load)
			  temp <= pin;
			else 
			  temp <= {1'b0, temp[3:1]};  end

	2'b11: begin
			if(load)
			  temp <= pin;  end

	default: temp <= temp; 
	endcase
end end


assign sout = temp[0]; 
assign pout = (mode == 2'b01 || mode == 2'b11) ? temp : 4'bxxxx;


endmodule