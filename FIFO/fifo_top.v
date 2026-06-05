module fifo_top (input clk,rst,input [7:0]data_in_top,output [7:0]data_out_top);

wire[7:0] data_out_temp; wire[7:0] data_out_fifo;
wire wr_enb,rd_enb, full,empty; 

module_a mod1 (clk,rst,data_in_top,data_out_temp, wr_enb);
fifo_8_8 fifo (clk,rst,wr_enb,rd_enb,data_out_temp,data_out_fifo, full,empty);
module_b mod2 (clk,rst,data_out_fifo,empty,data_out_top,rd_enb);

endmodule