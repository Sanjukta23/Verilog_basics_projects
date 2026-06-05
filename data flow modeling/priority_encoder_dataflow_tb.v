module  priority_encoder_dataflow_tb;

reg [3:0] d;
wire [1:0] y;

priority_encoder_dataflow dut (d,y);
initial 
begin
d = 4'b0001; #1;
d = 4'b0010; #1;
d = 4'b0110; #1;
d = 4'b1111; #1;
$stop;
end
endmodule