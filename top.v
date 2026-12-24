`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.11.2025 10:32:44
// Design Name: 
// Module Name: top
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


module oled_top(
input  clock, //100MHz onboard clock
input  reset,
//oled interface
output oled_spi_clk,
output oled_spi_data,
output oled_vdd,
output oled_vbat,
output oled_reset_n,
output oled_dc_n,
input [3:0] fsmState,
input [19:0] balance,
input inSuff,
input [3:0] sel
);
 reg [62*8 :0] myString;
 reg [62*8 :0] balanceString;  
  
 localparam StringLen = 62;
 
 
 /////////////////////for oled string change//////////////////////////////////////
 
 always @(*) begin
    case(fsmState)
        0:myString="                Welcome To The        ATM                    ";
        1:myString="                  Enter Card         Number                  ";
        2:myString="                Enter the Pin        Number                  ";
        3:myString=" Press         1.BalanceCheck  2.WithDraw      3.Deposit     ";
        5:myString="                 Transaction in      process                 ";
        4:begin
                if(sel==1) myString="                BalanceCheck is  selected                    ";
                else if (sel==2) myString="                  Enter the    Withdrawal       Amount      ";   
                else if (sel==3) myString="                  Enter the    Deposit          Amount      ";
                else myString = "                Invalid          Selection                   ";
        end
        6:begin
            if(inSuff) myString= "                 Insufficient    Funds                       ";
            else myString="               Transaction     Successful                    ";
            end
        7:begin
         myString= "                 Insufficient    Funds                       ";
        
        end
        
        default:myString="                   INVALID                                  ";
    endcase
 
 
 end

 ////////////////////////////////////////////////////////////////////////////////
 reg [1:0] state;
 reg [7:0] sendData;
 reg sendDataValid;
 integer byteCounter;
 wire sendDone;
 
// always@(posedge clock)
// begin
//    case()
// end
 localparam IDLE = 'd0,
            SEND = 'd1,
            DONE = 'd2;
 
 always @(posedge clock)
 begin
    if(reset)
    begin
        state <= IDLE;
        byteCounter <= StringLen;
        sendDataValid <= 1'b0;
    end
    else
    begin
        case(state)
            IDLE:begin
                if(!sendDone)
                begin
                    sendData <= myString[(byteCounter*8-1)-:8];
                    sendDataValid <= 1'b1;
                    state <= SEND;
                end
            end
            SEND:begin
                if(sendDone)
                begin
                    sendDataValid <= 1'b0;
                    byteCounter <= byteCounter-1;
                    if(byteCounter != 1)
                        state <= IDLE;
                    else
                        state <= DONE;
                end
            end
            DONE:begin
                state <=IDLE;
            end
        endcase
    end
 end
 
    
    
oledControl OC(
    .clock(clock), //100MHz onboard clock
    .reset(reset),
    //oled interface
    .oled_spi_clk(oled_spi_clk),
    .oled_spi_data(oled_spi_data),
    .oled_vdd(oled_vdd),
    .oled_vbat(oled_vbat),
    .oled_reset_n(oled_reset_n),
    .oled_dc_n(oled_dc_n),
    //
    .sendData(sendData),
    .sendDataValid(sendDataValid),
    .sendDone(sendDone)
        );    
    
endmodule
