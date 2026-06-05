module ram_8_8 (input clk,rst,wr_enb,input [7:0]data_in,input [2:0] wr_add,input[2:0]rd_add,output reg [7:0]data_out);
reg [7:0] mem [7:0];
integer i;

always @ (posedge clk or posedge rst) begin
 
 if(rst) begin
  for(i=0;i<8;i=i+1) begin
     mem[i]<= 8'b0; end
     data_out <= 8'b0; end
 else if(wr_enb)
     mem[wr_add]<=data_in;
 
 else 
     data_out<=mem[rd_add];
end
endmodule
