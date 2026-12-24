`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 11:51:15
// Design Name: 
// Module Name: pinCheck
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


module pinCheck(row,reset,pin,enable,valid);//pin checker

input [3:0]row;
input [15:0]pin;//pin number
input reset,enable;//enable
output reg valid;// valid
always@(*)begin
    if(enable) begin
    case(row)
        1:valid=(pin==16'h1234)?1'd1:1'd0;
        2:valid=(pin==16'h2345)?1'd1:1'd0;
        3:valid=(pin==16'h3456)?1'd1:1'd0;
        4:valid=(pin==16'h4567)?1'd1:1'd0;
        5:valid=(pin==16'h5678)?1'd1:1'd0;    
    endcase
    end
    //else valid=1'd0;
end

endmodule


