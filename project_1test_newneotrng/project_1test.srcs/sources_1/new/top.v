module top #(
    parameter NUM_CELLS = 3,          // Number of ring-oscillator cells for neoTRNG
    parameter NUM_INV_START = 5,      // Number of inverters in the first cell (odd)
    parameter SIM_MODE = 1'b0,        // Simulation mode (0 for physical randomness, 1 for simulation)
    parameter NUM_RAW_BITS = 16       // Number of raw bits per random sample byte (has to be a power of 2)
) (
    input wire clk,                   // System clock
    input wire reset_n,               // Active low reset
    input wire enable_trng,            // Enable signal for neoTRNG
    input wire ena,
    input wire [3:0] wea,
    input wire [31:0] addra,
    input wire [31:0] dina,
    output wire [31:0] douta,
    output wire rsta_busy,
    output wire rstb_busy,
    output wire bram_full
    
     
);

    // Signals between neoTRNG and dma_to_bram_bridge
    wire [7:0] neo_data_out;
    wire neo_valid;

    // Signals between dma_to_bram_bridge and BRAM
    wire [31:0] bram_dinb;
    wire [31:0] bram_addrb;
    wire bram_enb;
    wire [3:0] bram_web;

    // BRAM output signal
    wire [15:0] bram_doutb;

    // Instantiate neoTRNG
    neoTRNG #(
        .NUM_CELLS(NUM_CELLS),
        .NUM_INV_START(NUM_INV_START),
        .SIM_MODE(SIM_MODE),
        .NUM_RAW_BITS(NUM_RAW_BITS)
    ) neo_inst (
        .clk_i(clk),
        .rstn_i(reset_n),
        .enable_i(enable_trng & ~bram_full),    // Controlled by top module
        .valid_o(neo_valid),
        .data_o(neo_data_out)
    );

    // Instantiate dma_to_bram_bridge
    dma_to_bram_bridge bridge_inst (
        .clk(clk),
        .reset_n(reset_n),
        .data_in(neo_data_out),
        .valid_in(neo_valid),
        .dinb(bram_dinb),
        .addrb(bram_addrb),
        .enb(bram_enb),
        .web(bram_web),
        .full(bram_full)
    );

    // Instantiate BRAM (blk_mem_gen_0)
    blk_mem_gen_0 bram_inst (
        .clka(clk),               // Not used in this design
        .rsta(~reset_n),          // Active high reset for Port A
        .ena(ena),               // Port A disabled
        .wea(wea),            // Port A write disabled
        .addra(addra),            // Default address for Port A
        .dina(dina),             // Default input data for Port A
        .douta(douta),       // Unused Port A output
        .clkb(clk),               // Clock for Port B
        .rstb(~reset_n),          // Active high reset for Port B
        .enb(bram_enb),           // Enable signal for Port B
        .web(bram_web),           // Write enable for Port B
        .addrb(bram_addrb),       // Address for Port B
        .dinb(bram_dinb),         // Data input for Port B
        .doutb(bram_doutb),       // Data output for Port B
        .rsta_busy(rsta_busy),    // Busy signal for Port A reset
        .rstb_busy(rstb_busy)     // Busy signal for Port B reset
    );
    
    

endmodule
