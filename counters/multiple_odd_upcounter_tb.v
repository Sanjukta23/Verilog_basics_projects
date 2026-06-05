module multiple_odd_upcounter_tb;

reg clk, rst,enb;
reg [1:0] mode;
wire [3:0] count;

multiple_odd_upcounter dut (clk,rst,enb,mode,count);

initial clk = 0;
always #5 clk = ~ clk;

initial 
   begin
	
	rst = 0;
    enb = 0;
    mode = 2'b00;
	 
	$monitor("time=%0t clk=%b rst=%b enb=%b mode=%b count=%d" ,
          $time, clk, rst, enb, mode, count);
			 
	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b00;#50;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b01;#50;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b10;#70;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b11;#150;
	enb = 0; 
	#50 $finish;
	end
endmodule