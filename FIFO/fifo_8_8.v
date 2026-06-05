module fifo_8_8 (input clk,rst,wr_enb,rd_enb,input [7:0]data_in,output reg [7:0]data_out,output full,empty);

reg [7:0] mem [0:7];
reg [3:0] wr_ptr,rd_ptr;
integer i;

assign full = (wr_ptr[3] != rd_ptr[3]) && (wr_ptr[2:0] == rd_ptr[2:0]);
assign empty = (wr_ptr == rd_ptr);


always @ (posedge clk) begin
 
 if(rst) begin
  wr_ptr <= 0; rd_ptr <= 0; data_out <= 0;
  for(i=0;i<8;i=i+1) 
     mem[i]<= 8'b0; end
else begin
  if(wr_enb && full==0) begin
     mem[wr_ptr[2:0]]<=data_in;
	  wr_ptr<=wr_ptr+1'b1; end
 
 if(rd_enb && empty==0) begin
     data_out<=mem[rd_ptr[2:0]];
	  rd_ptr<=rd_ptr+1'b1; end
end end

endmodule
