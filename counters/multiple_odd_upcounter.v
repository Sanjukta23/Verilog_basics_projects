module multiple_odd_upcounter ( input clk, rst,enb,input [1:0] mode,output [3:0] count);

reg [3:0] counter_internal;

always @ ( posedge clk or posedge rst)
  
  begin
	if (rst) begin
	counter_internal <= 4'b 0000;end

    else if (enb) begin
        case (mode)

            // MOD-3 counter (0 → 1 → 2 → 3 → 0)
            2'b00:
                if (counter_internal == 4'd3)
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;

            // MOD-5 counter (0 → 1 → 2 → 3 → 4 → 5 → 0)
            2'b01:
                if (counter_internal == 4'd5)
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;

            // MOD-7 counter (0 → ... → 7 → 0)
            2'b10:
                if (counter_internal == 4'd7)
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;


            // MOD-9 counter (0 → ... → 9 → 0)
            2'b11: if (counter_internal == 4'd9)
                    counter_internal <= 0;
                else
                    counter_internal <= counter_internal + 1;
				default:
                counter_internal <= counter_internal;

        endcase
    end
end


assign count = counter_internal;


endmodule