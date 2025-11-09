// This module describes a circuit called "blink"
module blink (
    input wire clk,        // Input clock signal
    output reg led = 0       // Output LED signal
);
    reg [23:0] counter = 0;   // 24-bit counter register

    // Always block triggered on the rising edge of the clock
    always @(posedge clk) begin

        if (counter == 24'd10) begin // Check if counter reaches 12.5 million
            led <= ~led;          // Toggle the LED state
            counter <= 0;        // Reset the counter
        end
        else begin
            counter <= counter + 1; // Increment the counter
    end

    end
endmodule