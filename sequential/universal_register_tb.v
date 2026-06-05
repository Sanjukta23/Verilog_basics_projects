module universal_register_tb;

reg load,rst,clk,shift,sin;
reg [1:0] mode;
wire sout;
reg [3:0] pin;
wire [3:0] pout;

universal_register dut (clk,rst,load,shift,sin,pin,mode,pout,sout);

initial 
begin
{clk,rst,load,shift,sin,mode,pin} = 0;
end

always #5 clk = ~ clk;

initial 
   begin
	$monitor("T=%0t | clk=%b rst=%b load=%b shift=%b sin=%b mode=%b pin=%b | temp/pout=%b sout=%b",
	$time, clk, rst, load, shift, sin, mode, pin, pout, sout);
	
	rst = 1; #10;
	rst = 0; #10;
	mode = 2'b00;
	shift = 1'b1;
	 sin = 1'b1; #10;
	 sin = 1'b0; #10;
	 sin = 1'b1; #10;
	 sin = 1'b1; #50;
	 shift = 1'b0;
	 
	rst = 1; #10;
	rst = 0; #10;
	mode = 2'b01;
	shift = 1'b1;
	 sin = 1'b1; #10;
	 sin = 1'b0; #10;
	 sin = 1'b0; #10;
	 sin = 1'b1; #10;
	 shift = 1'b0;
	 
	rst = 1; #10;
	rst = 0; #10;
	mode = 2'b10;
	load = 1'b1;
	pin = 4'b0101;#10;
   load = 1'b0;
	
	rst = 1; #10;
	rst = 0; #10;
	mode = 2'b10;
	load = 1'b1;
	pin = 4'b1010;#10;
   load = 1'b0;
	
#50 $finish;
	end
endmodule
