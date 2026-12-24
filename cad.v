`timescale 1ns / 1ps


module cardreg (  
			input clk,
			input [3:0]key,
			input enable,
		   input reset,
			input keychange,
			output reg [31:0]cardNumber);
			
			
wire enter1;
//debounce db (keychange ,clock,enter1);
assign enter1=keychange;
always @(posedge enter1 or posedge reset )
 begin

       if(reset==1)
  cardNumber<=0;
        else if(enable) begin
        if (enter1) begin 
            cardNumber<=(cardNumber<<4)+key;end
        end
	
		
end

 
			
endmodule
			
