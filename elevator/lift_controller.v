module lift_controller ( input clk,rst,input [3:0]floor_req,input emergency_stop_btn,
                         output reg move_up,move_down,motor_stop,output reg [1:0] current_floor); 

parameter s_idle = 2'b00;
parameter s_up = 2'b01;
parameter s_down = 2'b10;
parameter s_emergency = 2'b11;

reg[1:0] current_state,next_state,target_floor;

always@(*) begin 
target_floor = current_floor;

if     (floor_req[0]) target_floor = 2'd0;
else if(floor_req[1]) target_floor = 2'd1;
else if(floor_req[2]) target_floor = 2'd2;
else if(floor_req[3]) target_floor = 2'd3;
end

always@(posedge clk or posedge rst) begin 
if(rst) current_state<=s_idle;
else current_state<=next_state; end

always@(posedge clk or posedge rst) begin 
if(rst) current_floor<=2'd0;
else if(current_state==s_up && current_floor < 2'd3)current_floor<=current_floor+1'b1;
else if(current_state==s_down && current_floor > 2'd0)current_floor<=current_floor-1'b1;
end

always@(*) begin 
next_state = current_state;
if(emergency_stop_btn) next_state= s_emergency;
else begin
case(current_state)
s_idle:begin
     if(target_floor > current_floor) next_state = s_up;
	  else if(target_floor < current_floor) next_state = s_down; end
s_up:begin
	   if(target_floor == current_floor) next_state = s_idle;
		else next_state = s_up; end
s_down:begin
      if(target_floor == current_floor) next_state = s_idle;
		else next_state = s_down; end
s_emergency:begin
if(!emergency_stop_btn) next_state = s_idle;
else next_state = s_emergency;end
default:next_state = s_idle;
endcase end end

always@(*) begin
move_up=1'b0; move_down=1'b0; motor_stop=1'b0;
case(current_state)
s_up: move_up = 1'b1;
s_down:move_down = 1'b1;
s_emergency:motor_stop = 1'b1;
s_idle:motor_stop = 1'b1;
endcase
end
endmodule


