
`timescale 1ns / 1ps

module vending_machine_1_tb;

    // Inputs
    reg clk;
    reg rst;
    reg money;

    // Output
    wire dispense;

    // Instantiate the DUT (Design Under Test)
    vending_machine_1 uut (
        .clk(clk),
        .rst(rst),
        .money(money),
        .dispense(dispense)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin

        // Initial values
        clk = 0;
        rst = 1;
        money = 0;

        // Apply reset
        #10;
        rst = 0;

        // Test 1: No money
        money = 0;
        #10;

        // Test 2: Insert money
        money = 1;
        #10;

        // Test 3: Keep money = 1
        money = 1;
        #10;

        // Test 4: Remove money
        money = 0;
        #10;

        // Test 5: Insert money again
        money = 1;
        #10;

        // Test 6: Reset while operating
        rst = 1;
        #10;

        rst = 0;
        money = 0;
        #10;

        $finish;

    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | clk=%b | rst=%b | money=%b | dispense=%b",
                  $time, clk, rst, money, dispense);
    end

endmodule
