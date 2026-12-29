module testbench;

reg reset;
reg enable;
reg input_a;
reg input_b;
wire out;

// Connect design module
digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .out(out)
);

// Waveform recording
initial begin
    $dumpfile("digital_controller.vcd");
    $dumpvars(0, testbench);
end

// Apply test cases
initial begin

    // Test Case 1: Normal operation
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    // Test Case 2: Reset active
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    // Test Case 3: Enable disabled
    reset = 0;
    enable = 0;
    input_a = 1;
    input_b = 1;
    #10;

    // Test Case 4: Input A disabled
    reset = 0;
    enable = 1;
    input_a = 0;
    input_b = 1;
    #10;

    // Test Case 5: Input B disabled
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 0;
    #10;

    $finish;
end

endmodule
