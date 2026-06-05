module mux_4_1_dataflow (input [1:0]s, input [3:0]d,output y);

wire w1,w2,w3,w4,w5,w6;

assign w1 = ~s[1];
assign w2 = ~s[0];

assign w3 = w1 & w2 & d[0];
assign w4 = s[0] & s[1] & d[1];
assign w5 = w1 & s[1] & d[2];
assign w6 = s[0] & s[1] & d[3];
assign y = w3 | w4 | w5 | w6;

endmodule