`timescale 1ns / 100ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 13:56:12
// Design Name: 
// Module Name: debounce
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


module debounce(input clk190, input din, input reset, output dout);
reg A,B,C;
always@(posedge clk190, posedge reset)
begin
if (reset ==1)
begin
A<=0;
B<=0;
C<=0;
end

else 
begin
A<=din;
B<=A;
C<=B;
end 
end 
 assign dout =A & B & ~C;

endmodule
