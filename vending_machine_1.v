`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.10.2026 12:46:12
// Design Name: 
// Module Name: vending_machine_1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module vending_machine_1(
    input clk,
    input rst,
    input money,
    output reg dispense

    );
    
    parameter s0 = 1'b0,
              s1 = 1'b1;
              
    reg state;
    reg next_state;
    
    
    
    // rst logic
    
    always @(posedge clk)begin
    if(rst)
    state <=s0;
    
    else
    state <= next_state;
    
    
    end
    
    
    // next stae logic
    
    always @(*)begin
    case(state)
    
    s0: 
    if(money)
    next_state = s1;
    
    else
    next_state = s0;
    
    
    s1:
    if(money)
    next_state = s1;
    else
    next_state = s0;
    
    endcase
    end
    
    
    //output logic
    always @(*)begin
    if(state == s1)
    dispense = 1;
    else
    dispense  = 0;
    
    end
    
    
    
    
endmodule
