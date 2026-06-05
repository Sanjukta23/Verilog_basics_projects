module ram_8_8_sp (input clk,rst,wr_enb,rd_enb,cs,input [2:0] add,input op_enb,inout [7:0]data);

reg [7:0] mem [0:7];
reg [7:0] temp_data;
integer i;

always @ (posedge clk or posedge rst) begin
 
 if(rst) begin
  for(i=0;i<8;i=i+1) begin
     mem[i]<= 8'b0; end
     temp_data <= 8'b0; end

 else if(wr_enb && cs)
     mem[add]<=data;
 
 else if(rd_enb && cs)
     temp_data<=mem[add];
end

assign data = (!wr_enb && cs && op_enb && rd_enb)? temp_data : 8'bz;
endmodule
