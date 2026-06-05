module hamming_code_tb;

reg[3:0] data_in; wire[6:0] data_out; wire[2:0] error_pos;
wire [3:0] data_out_decoder; wire error_detected; wire [6:0] corrected_code;

hamming_encoder dut1(data_in,data_out);
hamming_decoder dut2(data_out,data_out_decoder,error_pos,error_detected,corrected_code);

initial begin 

data_in = 4'b1101; #10;

    $display("--- Results ---");
    $display("Input Data:      %b", data_in);
    $display("Encoded Word:    %b", data_out);
    $display("Error Position:  %b", error_pos);
    $display("Corrected Code:  %b", corrected_code);
    $display("Decoded Data:    %b", data_out_decoder);
    
    #10 $finish;
end
endmodule

