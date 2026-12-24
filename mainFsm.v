`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 09:31:37
// Design Name: 
// Module Name: mainFsm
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

// module mainFsm(mechClock,clk,reset,key,keyChange);
module mainFsm(mechClock,clk,reset,selrc,stateOut,keyChange,cardNumber,validCard,validPin,pin,amount,
key,withdrawDepositEnable,selectEnable,pinCheckEnable,pinRegEnable,cardRegEnable,cardCheckEnable,
balanceEnable,amountRegEnable,amountReset,sel,updatedBalance,balance,inSuff);
   output keyChange;
   inout [7:0] selrc;
   output [3:0] stateOut;
   input clk,reset;
   input mechClock;//for transistioning through states
   output   [31:0] cardNumber;//stores the cardNumber
   output  validCard,validPin;
   output  [15:0] pin;//stores the pin value
   output  [19:0] amount;//this reg stores amount the user entered
   output [3:0]key;
    output [3:0] sel;
    output [19:0] balance;
    output inSuff;
    wire [31:0] cardNumber;
    wire [15:0] pin;
    wire [3:0] row;
    wire [3:0] key;
    parameter s0=4'd0,s1=4'd1,s2=4'd2,s3=4'd3,s4=4'd4,s5=4'd5;
    parameter s6=4'd6,s7=4'd7;
    reg [3:0] state,nextState;
    reg [1:0] pinwrong;
   
    output reg withdrawDepositEnable,selectEnable,pinCheckEnable,amountReset;
    output reg pinRegEnable,cardRegEnable,cardCheckEnable,balanceEnable,amountRegEnable;//these are enable pins for the modules
    reg load;//for loading the final balance  
    reg [19:0] storedBalance;
    wire [3:0] sel;//if decides wheater the user want to check balance ,amount withdrwal or amount deposit
   
    output wire [19:0] updatedBalance;
    wire [19:0] balance; //its the variable where the balance is stored,qits get assigned after balanceCheckEnable
    wire amountMainReset;
    assign amountMainReset=(amountReset|reset);
    assign stateOut=state;
    keypad_top keypad (clk,selrc,key,keyChange);
    cardreg CardRegister (clk,key,cardRegEnable,reset,keyChange,cardNumber);
    cardNoChecker CardChecker (cardNumber,reset,cardCheckEnable,validCard,row);
    pinReg PinRegister (clk,key,pinRegEnable,reset,keyChange,pin);
    pinCheck PinChecker (row,reset,pin,pinCheckEnable,validPin);
    updateBalance BalanceUpdater (reset,balanceEnable,load,updatedBalance,row,balance);
    selReg SelectionRegister (clk,key,selectEnable,reset,keyChange,sel);
    amountReg AmountRegister (clk,key,amountRegEnable,amountMainReset,keyChange,amount);
    amountWithdrawDeposit WithdrawDeposit (withdrawDepositEnable,balance,amount,sel,inSuff,updatedBalance);
    wire mechClockOut;
    Clk_Div_190 A1(clk,reset,clk190);   
    debounce db (clk190, mechClock,reset,mechClockOut);
    
    always @(*) begin
        case (state)
            s0:begin
                withdrawDepositEnable=0;
                selectEnable=0;
                pinCheckEnable=0;
                pinRegEnable=0;
                cardRegEnable=0;
                cardCheckEnable=0;
                load=0;
                nextState=s1;
            end
            s1:begin
                cardRegEnable<=1;
                cardCheckEnable<=1;
                amountRegEnable<=0;
                balanceEnable<=0;
                amountReset<=1; 
                nextState<=s2;
            end 
           s2: begin
                cardRegEnable = 1;
                pinRegEnable  = 0;
                pinCheckEnable = 0;
                if (validCard) begin
                    cardRegEnable = 0;        
                    cardCheckEnable = 0;
                    pinRegEnable = 1;         
                    pinCheckEnable = 1;      
                    nextState = s3;           
                    amountReset = 0;
                 end
                 else begin
                    nextState = s1;         
                 end
                 end

            s3:begin
                if(validPin) begin
                    cardRegEnable=0;
                    pinRegEnable=0;
                    balanceEnable=1;
                    selectEnable=1;  
                    case(sel)
                        1:nextState=s4;
                        2:nextState=s4;
                        3:nextState=s4;
                        default:nextState=s3;
                    endcase
                end
                 else if (!validPin && pinwrong < 3) begin
                    nextState = s2;         
                 end
                else begin
                 nextState=s1;
                end
            end
            s4:begin  
                selectEnable=0;                        
                if(sel==4'd1) begin
                    nextState=s6;
                end
                else  begin
                    amountRegEnable=1;
                    balanceEnable=0;
                    selectEnable=0;
                    withdrawDepositEnable=1;
                    nextState=s5;
                    case(inSuff)
                        1:nextState=s7;
                        0:nextState=s5;
                    endcase
                end
            end
            s7:begin
                  nextState=s6;              
            end
            s5:begin
                selectEnable=0;
                balanceEnable=1;
                withdrawDepositEnable=0;
                selectEnable=0;
                amountRegEnable=1;
                storedBalance=0;
                if(!inSuff) begin
                    load=1;
                end
                nextState=s6;
                end
            s6:begin
                balanceEnable=0;
                withdrawDepositEnable=0;
                selectEnable=0;
                pinCheckEnable=0;
                pinRegEnable=0;
                cardRegEnable=0;
                cardCheckEnable=0;
                balanceEnable=0;
                amountRegEnable=0;
                load=0;
                storedBalance=0;
                nextState=s1;
            end
            default:nextState=s1; 
        endcase
    end 
    always @(posedge mechClockOut or posedge reset) begin
      if(reset) begin
        state=s0;
      end
      else begin
        state=nextState;
      end
      end
      


always @(posedge mechClockOut or posedge reset) begin
    if (reset) begin
        pinwrong <= 0;
    end
    else begin
        if (state == s2 && validPin==0) begin
            pinwrong <= pinwrong + 1;
        end
    end
end

endmodule
