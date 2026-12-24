`timescale 1ns / 1ps


module pinReg(
            input clk,
			input [3:0]key,
			input enable,
		   input reset,
			input keyChange,
			output reg [15:0]pn
      );
			
			
wire enter1;
//debounce db1 (keyChange ,clk,enter1);
assign enter1=keyChange;
always @(posedge enter1 or posedge reset)
begin

  if(reset==1)
 pn<=0;
  else if(enable) begin
      if (enter1) begin 
      pn<=(pn<<4)+key;
      end
  end    
  end   
endmodule