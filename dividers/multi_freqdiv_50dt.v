module multi_freqdiv_50dt(
    input clk, rst, enb,
    input [1:0] mode,
    output [3:0] count,
    output f_out
);

reg [3:0] counter_internal;
reg enb1, enb2;

// 1. Main Counter Logic
always @ (posedge clk or posedge rst) begin
    if (rst) 
        counter_internal <= 0;
    else if (enb) begin
        case (mode)
            2'b00: counter_internal <= (counter_internal >= 2) ? 0 : counter_internal + 1; // MOD-3
            2'b01: counter_internal <= (counter_internal >= 4) ? 0 : counter_internal + 1; // MOD-5
            2'b10: counter_internal <= (counter_internal >= 6) ? 0 : counter_internal + 1; // MOD-7
            2'b11: counter_internal <= (counter_internal >= 8) ? 0 : counter_internal + 1; // MOD-9
            default: counter_internal <= 0;
        endcase
    end
end

// 2. Posedge Signal
always @ (posedge clk or posedge rst) begin
    if (rst) 
        enb1 <= 0;
    else begin
        case (mode)
            2'b00: enb1 <= (counter_internal < 1); 
            2'b01: enb1 <= (counter_internal < 2);
            2'b10: enb1 <= (counter_internal < 3);
            2'b11: enb1 <= (counter_internal < 4);
            default: enb1 <= 0;
        endcase
    end
end

// 3. Negedge Signal
always @ (negedge clk or posedge rst) begin
    if (rst) 
        enb2 <= 0;
    else begin
        case (mode)
            2'b00: enb2 <= (counter_internal < 1);
            2'b01: enb2 <= (counter_internal < 2);
            2'b10: enb2 <= (counter_internal < 3);
            2'b11: enb2 <= (counter_internal < 4);
            default: enb2 <= 0;
        endcase
    end
end

assign count = counter_internal;
assign f_out = enb1 | enb2;

endmodule
