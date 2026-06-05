module hamming_top (
    input [3:0] raw_data_in,
    output [3:0] corrected_data_out,
    output error_detected
);
    wire [6:0] encoded_signal;

    // Instantiate Encoder
    hamming_encoder enc (
        .data_in(raw_data_in),
        .data_out(encoded_signal)
    );

    // Instantiate Decoder
    hamming_decoder dec (
        .code_in(encoded_signal),
        .data_out(corrected_data_out),
        .error_detected(error_detected)
        // Other ports as needed
    );
endmodule
