module multiple_downcounter ( input clk, rst,enb,input [1:0] mode,output reg mod2_count,output reg[1:0] mod4_count,output reg[2:0] mod8_count,output reg[3:0] mod16_count);

reg [3:0] counter_internal;

always @ ( posedge clk or posedge rst)
  
  begin
	if (rst) begin
	counter_internal <= 4'b 0000;end
	else if(enb)
	counter_internal <= counter_internal - 1'b1;
	else
	counter_internal <= counter_internal;
	end
always @ ( posedge clk or posedge rst)
  begin
  if (rst) begin
        mod2_count  <= 0;
        mod4_count  <= 0;
        mod8_count  <= 0;
        mod16_count <= 0;
    end
    else begin
  
  case(mode)
	2'b00: begin
			 mod2_count<=counter_internal[0]; end

   2'b01: begin
			 mod4_count<=counter_internal[1:0]; end

   2'b10: begin
			 mod8_count<=counter_internal[2:0]; end

   2'b11: begin
			 mod16_count<=counter_internal[3:0]; end
 
  default:begin
  mod2_count <= 0; mod4_count<= 0; mod8_count<= 0; mod16_count<= 0; end
	endcase
end end
endmodule