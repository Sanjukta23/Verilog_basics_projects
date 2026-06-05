module priority_encoder_4_2_tb;

reg [3:0] din;
wire [1:0] y;

priority_encoder_4_2 dut (din,y);
initial 
begin
din = 4'b0001; #1;
din = 4'b0010; #1;
din = 4'b0011; #1;
din = 4'b1010; #1;
end
endmodule