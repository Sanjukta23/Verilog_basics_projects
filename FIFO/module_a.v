module module_a (input clk,rst,input [7:0]data_in,output reg [7:0]data_out,output reg wr_enb);
reg [7:0] prev_data;

always @ (posedge clk) begin
 if(rst) begin
 data_out<=0; wr_enb=0; prev_data<=0; end
 
 else begin
 if (data_in != prev_data && data_in != 0) begin
 data_out<=data_in; wr_enb=1;prev_data <= data_in; end 
 else begin
 wr_enb   <= 0;
 end
 end end
endmodule

