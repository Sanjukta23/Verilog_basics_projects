module shift;

reg[3:0] a;
reg[3:0] b;
reg[3:0] c;

reg[3:0] lr;
reg[3:0] ll;
reg[3:0] ar;
reg[3:0] al;

initial 
    begin
	  a=4'b1010;
	  lr=a>>1;
	  $display("Logic right shift is %b",lr);
	end
endmodule