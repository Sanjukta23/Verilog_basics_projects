module module_b (input clk,rst,input [7:0]data_in,input empty,output reg [7:0]data_out,output reg rd_enb);

parameter idle=2'b00; parameter s1=2'b01; parameter data_state = 2'b10; 
reg [1:0] ps,ns;

 always @ (posedge clk) begin
        if (rst) begin
            data_out <= 0;
            rd_enb   <= 0;
        end else if (!empty) begin
            // FIFO has data! Read it immediately.
            rd_enb   <= 1;
            data_out <= data_in;
        end else begin
            // FIFO is empty, stop reading, but KEEP the last data_out value
            rd_enb   <= 0;
        end
    end
endmodule