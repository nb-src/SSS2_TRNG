module dma_to_bram_bridge (
    input wire clk,
    input wire reset_n,
    input wire [7:0] data_in,     // 8-bit input data
    input wire valid_in,          // Valid signal for input data
    output reg [31:0] dinb,       // Data input for BRAM
    output reg [31:0] addrb,      // Address for BRAM
    output reg enb,               // Enable signal for BRAM
    output reg full,              // BRAM full
    output reg [3:0] web         // BRAM reset busy signal
);

    // Parameters
    localparam MEMORY_DEPTH = 1024;   // Depth of the memory
    localparam ADDR_WIDTH = 10;       // Log2(MEMORY_DEPTH)

    // Address and byte position tracking
    reg [ADDR_WIDTH-1:0] address_counter;
    reg [1:0] byte_counter; // Byte position within a 32-bit word (0 to 3)

    // State machine states
    reg [1:0] state;
    
    wire write = valid_in && !full;

    localparam IDLE  = 2'b00,
               WRITE = 2'b01,
               NEXT_BYTE = 2'b10;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            // Reset all signals
            state <= IDLE;
            dinb <= 32'b0;
            addrb <= 32'b0;
            enb <= 1'b0;
            web <= 4'b0000;
            address_counter <= 0;
            byte_counter <= 0;
            full <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    if (write) begin
                        // Write the first byte of data
                        dinb[byte_counter*8 +: 8] <= data_in; // Insert data at the correct byte position
                        addrb <= {19'b0, address_counter, 2'b0};   // Set memory address, shift left twice, as theres 4 bytes in a word
                        enb <= 1'b1;                        // Enable BRAM
                        web <= 4'b0001 << byte_counter;     // Enable write for the current byte
                        state <= WRITE;
                    end
                end

                WRITE: begin
                    // Complete the write cycle
                    enb <= 1'b0;          // Disable memory
                    web <= 4'b0000;       // Disable write
                    state <= NEXT_BYTE;
                end

                NEXT_BYTE: begin
                    if (byte_counter == 3) begin
                        // If all 4 bytes are written, increment the address
                        byte_counter <= 0;
                        if (address_counter == MEMORY_DEPTH - 1) begin 
                            full <= 1;
                            address_counter <= 0;
                        end else begin
                            address_counter <= address_counter + 1;
                        end
                    end else begin
                        // Move to the next byte
                        byte_counter <= byte_counter + 1;
                    end

                    // Wait for the next valid input data
                    if (write) begin
                        dinb[byte_counter*8 +: 8] <= data_in; // Insert data at the next byte position
                        enb <= 1'b1;                        // Enable BRAM
                        web <= 4'b0001 << byte_counter;     // Enable write for the next byte
                        state <= WRITE;
                    end else begin
                        state <= IDLE;
                    end
                end
            endcase
        end
    end
endmodule
