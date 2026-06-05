module multiple_downcounter_tb;

reg clk, rst,enb;
reg [1:0] mode;
wire mod2_count;wire [1:0] mod4_count;wire [2:0] mod8_count; wire [3:0] mod16_count;

multiple_downcounter dut (clk,rst,enb,mode,mod2_count,mod4_count,mod8_count,mod16_count);

initial 
begin
{clk,rst,enb,mode} = 0;
end

always #5 clk = ~ clk;

initial 
   begin
	$monitor("time=%0t clk=%b rst=%b enb=%b mode=%b mod2=%b mod4=%b mod8=%b mod16=%b",
          $time, clk, rst, enb, mode, mod2_count, mod4_count, mod8_count, mod16_count);
			 
	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b00;#70;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b01;#70;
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