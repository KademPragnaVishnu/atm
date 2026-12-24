`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 13:57:27
// Design Name: 
// Module Name: Clk_Div_190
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


module Clk_Div_190(input mclk, input reset, output clk190

    );
    reg[18:0]clk_div;
    always@(posedge mclk,posedge reset)
    begin
    if(reset==1)
    clk_div=0;
    else
    clk_div=clk_div+1;
    end
    assign clk190 = clk_div[18];
endmodule
