`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 12:28:34
// Design Name: 
// Module Name: amountWithdrawDeposit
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

//select==2->withdrwal;
//select==3->deposit
module amountWithdrawDeposit(enable,balance,amount,select,inSuff,updatedBalance);
    input enable;//select pin decides wheater it should be withdrawl or deposit
    input [3:0] select;
    input [19:0] balance,amount;
    output reg [19:0] updatedBalance;
    output reg inSuff;
   
    always @(*) begin

     if(enable) begin
        if(select==4'h1) begin
            updatedBalance=balance;
            inSuff=0;
        end
        if(select==4'h3) begin
            updatedBalance=balance+amount;
            inSuff=0;
        end
 
        else  begin
            if (amount>balance) begin
                 updatedBalance=0;
                 inSuff=1;
            end
            else begin
                updatedBalance=balance-amount;
                inSuff=0;
            end
        end
        end
        else inSuff=0;
    
    end
    
    
endmodule
