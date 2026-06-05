module multiple_odd_freqdiv_tb;

reg clk, rst,enb;
reg [1:0] mode;
wire [3:0] count;
wire f_3, f_5, f_7, f_9;

multiple_odd_freqdiv dut (clk,rst,enb,mode,count,f_3, f_5, f_7, f_9);

initial clk = 0;
always #5 clk = ~ clk;

initial 
   begin
	
	rst = 0;
    enb = 0;
    mode = 2'b00;
	 
	$monitor("time=%0t clk=%b rst=%b enb=%b mode=%b count=%d | f_3=%b f_5=%b f_7=%b f_9=%b" ,
          $time, clk, rst, enb, mode, count,f_3, f_5, f_7, f_9);
	
	 rst = 0;
    enb = 0;
    mode = 2'b00;
    #1; 

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b00;#150;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b01;#150;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b10;#150;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b11;#150;
	enb = 0; 
	
	#50 $finish;
	end
endmodule