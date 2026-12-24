`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 12:16:35
// Design Name: 
// Module Name: amountReg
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


module amountReg(
 input clk,
			input [3:0]key,
			input enable,
		   input reset,
			input keyChange,
			output reg [19:0]sel);
			
			
wire enter1;
//debounce db1 (keyChange ,clk,enter1);
assign enter1=keyChange;
always @(posedge enter1 or posedge reset)
begin

  if(reset==1)
 sel<=0;
  else if(enable) begin
      if (enter1) begin 
      sel<=(sel<<4)+key;
      end
  end    
  end   
endmodule

