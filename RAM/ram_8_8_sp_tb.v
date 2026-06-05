module ram_8_8_sp_tb;

reg clk,rst,wr_enb,rd_enb,cs,op_enb;
reg [2:0] add;
reg [7:0] tb_data;
wire [7:0]data;
reg cs1, cs2, cs3, cs4;

assign data = (wr_enb) ? tb_data : 8'bz;

ram_8_8_sp dut1 (clk,rst,wr_enb,rd_enb,cs1,add,op_enb,data);
ram_8_8_sp dut2 (clk,rst,wr_enb,rd_enb,cs2,add,op_enb,data);
ram_8_8_sp dut3 (clk,rst,wr_enb,rd_enb,cs3,add,op_enb,data);
ram_8_8_sp dut4 (clk,rst,wr_enb,rd_enb,cs4,add,op_enb,data);

initial begin
    $display("Time\t rst\t CS(1234)\t Addr\t wr\t rd\t Data");
    $monitor("%0t\t %b\t %b%b%b%b\t\t %d\t %b\t %b\t %h", 
             $time, rst, cs1, cs2, cs3, cs4, add, wr_enb, rd_enb, data);
end
always @ (*) begin
{cs1, cs2, cs3, cs4} = 4'b0000; // Default all off
if(cs) begin
if(add == 2'b00) begin
 cs1=1'b1; cs2=1'b0; cs3=1'b0; cs4=1'b0; end
 
else if(add == 2'b01) begin
 cs1=1'b0; cs2=1'b1; cs3=1'b0; cs4=1'b0; end
 
else if(add == 2'b10) begin
 cs1=1'b0; cs2=1'b0; cs3=1'b1; cs4=1'b0; end
 
else if(add == 2'b11) begin
 cs1=1'b0; cs2=1'b0; cs3=1'b0; cs4=1'b1; end end end
 
 initial begin 
 {clk,rst,wr_enb,rd_enb,cs,op_enb,add,tb_data} = 0; end

always #5 clk = ~clk;
 
initial begin
 @(negedge clk) rst =1;
 @(negedge clk) rst =0;
 
 @(negedge clk) wr_enb=1'b1;cs=1'b1;tb_data=8'b1101_0111;add=2'b00;#5;
 @(negedge clk) wr_enb=1'b1;cs=1'b1;tb_data=8'b1001_0101;add=2'b01;#5;
 @(negedge clk) wr_enb=1'b1;cs=1'b1;tb_data=8'b1010_0101;add=2'b10;#5;
 @(negedge clk) wr_enb=1'b1;cs=1'b1;tb_data=8'b1111_0110;add=2'b11;wr_enb=1'b0;#5;
 
 @(negedge clk) rd_enb=1'b1;cs=1'b1;add=2'b00;op_enb=1'b1;#5;
 @(negedge clk) rd_enb=1'b1;cs=1'b1;add=2'b01;op_enb=1'b1;#5;
 @(negedge clk) rd_enb=1'b1;cs=1'b1;add=2'b10;op_enb=1'b1;#5;
 @(negedge clk) rd_enb=1'b1;cs=1'b1;add=2'b11;op_enb=1'b1;#20;
 
 $stop; end
 endmodule


