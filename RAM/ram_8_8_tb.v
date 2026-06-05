module ram_8_8_tb;

reg clk,rst,wr_enb;
reg [7:0]data_in;
wire [7:0]data_out;
reg [2:0] wr_add;
reg [2:0]rd_add;

ram_8_8 dut (clk,rst,wr_enb,data_in,wr_add,rd_add,data_out);

initial begin 
 {clk,rst,wr_enb,data_in,wr_add,rd_add} = 0; end

always #5 clk = ~clk;

initial begin 
$monitor("%0t\t %b\t %b\t %d\t %d\t %d\t %d", 
             $time, rst, wr_enb, wr_add, data_in, rd_add, data_out);

rst=1; #10;
rst=0;

wr_enb=1;
wr_add= 3'b100;
data_in = 5; #10;

wr_enb=1;
wr_add= 3'b101;
data_in = 10; #10;

wr_enb=0;
rd_add= 3'b100; #10;
rd_add= 3'b101; # 100;

$stop;
end 
endmodule