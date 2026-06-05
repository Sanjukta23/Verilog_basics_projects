module multiple_odd_freqdiv ( input clk, rst,enb,input [1:0] mode,output [3:0] count,output f_3,output f_5,output f_7,output f_9);

reg [3:0] counter_internal;

always @ ( posedge clk or posedge rst)
  
  begin
	if (rst) 
	counter_internal <= 0;
	
    else if (enb) begin
	 
        case (mode)

            // MOD-3 counter (0 → 1 → 2 → 3 → 0)
            2'b00:
                if (counter_internal >= 4'd2) 
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;

            // MOD-5 counter (0 → 1 → 2 → 3 → 4 → 5 → 0)
            2'b01:
                if (counter_internal >= 4'd4) 
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;

            // MOD-7 counter (0 → ... → 7 → 0)
            2'b10:
                if (counter_internal >= 4'd6) 
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;


            // MOD-9 counter (0 → ... → 9 → 0)
            2'b11: if (counter_internal >= 4'd8) 
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;
				default:
                counter_internal <= 4'd0;

        endcase
    end
	 
end

assign count = counter_internal;

// Divide outputs using counter bits (simple frequency division)
assign f_3 = (mode == 2'b00) ? counter_internal[1] : 1'b0; 
assign f_5 = (mode == 2'b01) ? counter_internal[2] : 1'b0; 
assign f_7 = (mode == 2'b10) ? counter_internal[2] : 1'b0; 
assign f_9 = (mode == 2'b11) ? counter_internal[3] : 1'b0; 

endmodule