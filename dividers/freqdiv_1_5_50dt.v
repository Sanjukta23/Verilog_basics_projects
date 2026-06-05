module freqdiv_1_5_50dt ( input clk, rst,enb,output f_1_5);

reg [1:0] counter_internal;
reg enb1,enb2;

always @ ( posedge clk or posedge rst)
  
  begin
	if (rst) begin
	counter_internal <= 0; 
	end
	else if (enb &&  counter_internal ==2) 
            counter_internal <= 2'b00;
   else if (enb &&  counter_internal < 2) 
            counter_internal <= counter_internal + 1'b1;
    end

always @ ( posedge clk ) begin
if (counter_internal ==2) 
        enb1 <= 1'b1;
    else 
        enb1 <= 1'b0;
end

always @ ( negedge clk ) begin
if (counter_internal ==1) 
        enb2 <= 1'b1;
    else 
        enb2 <= 1'b0;
end


assign f_1_5 = enb1 ^ enb2;
endmodule