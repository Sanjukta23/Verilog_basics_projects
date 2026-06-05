module decoder_2_4_dataflow_tb;

reg [1:0] a;
wire [3:0] y;

decoder_2_4_dataflow dut (a,y);
initial 
begin
a = 2'b00; #1;
a = 2'b01; #1;
a = 2'b10; #1;
a = 2'b11; #1;
$stop;
end
endmodule