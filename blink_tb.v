// This is the testbench module
`timescale 1ns / 1ps

module blink_tb;

    // Testbench signals
    // 'reg' types to drive inputs
    reg tb_clk = 0;

    // 'wire' types to monitor outputs
    wire tb_led;

    // Instantiate the blink module
    // This creates one copy of your "blink" module
    // We call it "UUT" (Unit Under Test)
    blink UUT (
        .clk(tb_clk),   // Connect testbench clock to module clock
        .led(tb_led)    // Connect module LED output to testbench wire
    );

    // Clock generator
    // This 'always' block will run forever,
    // creating a 10ns period block (100 MHz)
    always #5 tb_clk = ~tb_clk;

    // Simulation Runner
    // This 'initial' block runs once at the start
    initial begin
        // Tell the simulator to record all signals
        // so we can see them in waveform graph
        $dumpfile("blink.vcd");
        $dumpvars(0, UUT); // Record all signals inside the UUT

        // Run the simulation for 300 ns
        #300;

        // Stop the simulation
        $finish;
    end

endmodule