module lift_controller_tb;
 
reg clk,rst,emergency_stop_btn; reg [3:0]floor_req;
wire move_up,move_down,motor_stop;wire [1:0] current_floor;

lift_controller dut(clk,rst,floor_req,emergency_stop_btn,move_up,move_down,motor_stop,current_floor); 

initial clk = 0; 
always #5 clk= ~clk;

 initial begin
  $monitor("Time=%0t | State=%b | Floor=%d | Up=%b Down=%b Stop=%b | Req=%b Emergency=%b", 
             $time, dut.current_state, current_floor, move_up, move_down, motor_stop, floor_req, emergency_stop_btn);
    
        // 1. Reset
        rst = 1; floor_req = 0; emergency_stop_btn = 0; #10 rst = 0;

        // 2. Case: Move Up (0 to 3)
        floor_req = 4'b1000; 
        wait(current_floor == 3); #10;
        $display("At Floor 3. Motor Stop: %b", motor_stop);

        // 3. Case: Emergency Stop while moving Down (3 to 0)
        floor_req = 4'b0001; 
        #5 emergency_stop_btn = 1; // Stop mid-way
        #20 $display("Emergency at Floor: %d, Motor Stop: %b", current_floor, motor_stop);
        
        // 4. Case: Priority & Recovery (Req 0 and 2 simultaneously)
        emergency_stop_btn = 0;
        floor_req = 4'b0101; 
        wait(current_floor == 0); // Prioritizes bit [0]
        #10 $display("Recovered to Floor 0 (Priority check)");

        #20 $finish;
    end
endmodule