`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 15:40:14
// Design Name: 
// Module Name: updateBalance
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



module updateBalance(reset,enable,load,balanceIn,row,balanceOut);
    input reset,load,enable;
    input [19:0] balanceIn;
    input [3:0] row;
    output reg [19:0] balanceOut;
    reg [19:0] register[3:0];
    always @(*) begin
     
           
        if(reset) begin 
            $display ("load=%d,balanceOut=%h",load,balanceOut);
            register[0]=16'h1000;
            register[1]=16'h0100;
            register[2]=16'h5000;
            register[3]=16'h9999;
            register[4]=16'h9865;
            balanceOut =16'h0000;
        end
       else if(enable) begin
           if(load) begin
                $display ("load=%d,balanceOut=%h",load,balanceOut);
                register[row] = balanceIn;
                balanceOut=balanceIn;
           end
           else begin 
                $display ("load=%d,balanceOut=%h,",load,balanceOut);
                balanceOut = register[row];
           end 
        end
    end
endmodule