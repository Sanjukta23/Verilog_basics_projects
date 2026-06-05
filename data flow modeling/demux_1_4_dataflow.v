module demux_1_4_dataflow (input [1:0]s, input d ,output[3:0]y);

wire w1,w2;

assign w1 = ~s[1];
assign w2 = ~s[0];

assign y[0] = w1 & w2 & d;
assign y[1] = s[0] & w1 & d;
assign y[2]= w2 & s[1] & d;
assign y[3] = s[0] & s[1] & d;


endmodule