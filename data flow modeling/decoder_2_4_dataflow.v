module decoder_2_4_dataflow (input [1:0] a,output[3:0]y);
wire w1,w2;
assign w1 = ~a[1];
assign w2 = ~a[0];

assign y[0] =w1 & w2;
assign y[1] = w1 & a[0];
assign y[2] = w2 & a[1];
assign y[3] = a[0] & a[1];

endmodule