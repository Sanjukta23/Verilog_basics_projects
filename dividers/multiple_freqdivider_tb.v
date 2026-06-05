module multiple_freqdivider_tb;

reg clk, rst,enb;
reg [1:0] mode;
wire f_2,f_4,f_8,f_16;

multiple_freqdivider dut (clk,rst,enb,mode,f_2,f_4,f_8,f_16);

initial 
begin
{clk,rst,enb,mode} = 0;
end

always #5 clk = ~ clk;

initial 
   begin
	$monitor("time=%0t clk=%b rst=%b enb=%b mode=%b f_2=%b f_4=%b f_8=%b f_16=%b",
          $time, clk, rst, enb, mode, f_2,f_4,f_8,f_16);
			 
	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b00;#500;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b01;#500;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b10;#500;
	enb = 0; #20;

	rst = 1; #10;
	rst = 0; #10;
	enb = 1;
	mode = 2'b11;#500;
	enb = 0; 
	#50 $finish;
	end
endmodule