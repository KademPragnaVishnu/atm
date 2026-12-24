`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.11.2025 10:26:30
// Design Name: 
// Module Name: MAIN_ATM_ILA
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


module MAIN_ATM_ILA(mechClock,clk,reset,selrc,stateOut,keyChange,
//oled interfaces
oled_spi_clk,
 oled_spi_data,
 oled_vdd,
 oled_vbat,
 oled_reset_n,
 oled_dc_n
);

output oled_spi_clk;
output oled_spi_data;
output oled_vdd;
output oled_vbat;
output oled_reset_n;
output oled_dc_n;
input clk;
input mechClock;
input reset;
inout [7:0]selrc;
output [3:0]stateOut;
output keyChange;
wire [31:0]cardNumber;
wire [15:0]pin;
wire [19:0]amount;
wire [3:0]key;
wire [3:0] sel;
wire [19:0]updatedBalance,balance;
wire withdrawDepositEnable,selectEnable,pinCheckEnable,amountReset,pinRegEnable,cardRegEnable,cardCheckEnable,balanceEnable,amountRegEnable;
mainFsm m (mechClock,clk,reset,selrc,stateOut,keyChange,cardNumber,validCard,validPin,pin,amount,key,withdrawDepositEnable,selectEnable,
pinCheckEnable,pinRegEnable,cardRegEnable,cardCheckEnable,balanceEnable,amountRegEnable,amountReset,sel,updatedBalance,balance,inSuff);
ila_0 L1(.clk(clk),.probe0(cardNumber),.probe1(validCard),.probe2(pin),.probe3(validPin),.probe4(amount),.probe5(stateOut),.probe6(key),.probe7(withdrawDepositEnable),.probe8(selectEnable),
.probe9(pinCheckEnable),.probe10(pinRegEnable),.probe11(cardRegEnable),.probe12(balanceEnable),.probe13(amountRegEnable),.probe14(amountReset)
,.probe15(sel),.probe16(updatedBalance),.probe17(balance),.probe18(inSuff));
oled_top oled ( clk, reset,oled_spi_clk,oled_spi_data,oled_vdd,oled_vbat,oled_reset_n,oled_dc_n,stateOut,balance,inSuff,sel);




endmodule
