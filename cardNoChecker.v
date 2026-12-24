`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 10:33:33
// Design Name: 
// Module Name: cardNoChecker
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


module cardNoChecker(cardNumber,reset,enable,valid,row);
    input [31:0] cardNumber;
    input reset,enable;
    output reg valid;
    output reg [3:0] row;
    always @(*) begin
          if(enable) begin
            case(cardNumber)  
                32'h80814713:begin  
                        valid=1'd1;
                        row=  4'd1;          
                  end
                32'h93810256:begin  
                        valid=1'd1;
                        row=  4'd2;          
                  end
                32'h73495319:begin  
                        valid=1'd1;
                        row=  4'd3;          
                  end
                32'h63931990:begin  
                        valid=1'd1;
                        row=  4'd4;          
                  end                
                32'h83176076:begin  
                        valid=1'd1;
                        row=  4'd5;          
                  end  
                    default:begin
                        valid=1'd0;
                        row=4'd6;
                    end
            endcase
            end
            
        
          
    end


endmodule


