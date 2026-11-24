`timescale 1ns / 1ps

module top_tb;

    // Parameters for neoTRNG
    parameter NUM_CELLS = 3;
    parameter NUM_INV_START = 5;
    parameter SIM_MODE = 1'b1; // Simulation mode for faster testing

    // Testbench signals
    reg clk;
    reg reset_n;
    reg enable_trng;

    // Instantiate the top module
    top #(
        .NUM_CELLS(NUM_CELLS),
        .NUM_INV_START(NUM_INV_START),
        .SIM_MODE(SIM_MODE)
    ) uut (
        .clk(clk),
        .reset_n(reset_n),
        .enable_trng(enable_trng)
    );

    // Clock generation (50 MHz clock -> 20 ns period)
    always #10 clk = ~clk;

    // Testbench process
    initial begin
        // Initialize signals
        clk = 0;
        reset_n = 0;
        enable_trng = 0;

        // Apply reset
        $display("Applying reset...");
        #50;
        reset_n = 1; // Deassert reset
        $display("Reset deasserted.");

        // Enable TRNG
        #50;
        $display("Enabling TRNG...");
        enable_trng = 1;

        // Wait for some cycles to observe behavior
        #3000;
        //$display("Disabling TRNG...");
        //enable_trng = 0;
        #3000;
        #3000;
        #3000;
        
        // Observe more behavior after disabling
        #200;

        // End simulation
       // $stop;
    end

    // Monitor signals for debugging
    initial begin
        $monitor("Time: %0t | Reset: %b | Enable TRNG: %b | Clock: %b", $time, reset_n, enable_trng, clk);
    end

endmodule
