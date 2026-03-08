`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.01.2026 19:21:48
// Design Name: 
// Module Name: decreg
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


module decreg(
input reset,
input clk,
input regwriteD,
input [1:0] rescontrolD,
input [3:0]  ALUcontrolD,
input [1:0] type,
input [31:0] RD1,
input [31:0] RD2,
input [31:0] PCD,
input [4:0] RdD,
input [31:0] immExtD,
input [31:0] PCPLUS4D,
input wrendmD,
output reg wrendmE,
output reg  regwriteE,
output reg   [1:0] rescontrolE,
output reg  [3:0]  ALUcontrolE,

output reg [31:0] RD1E,
output reg  [31:0] RD2E,
output reg  [31:0] PCE,
output reg  [31:0] RdE,
output reg  [31:0] immExtE,
output reg  [31:0] PCPLUS4E
    );
    
always @(posedge clk or posedge reset) begin
    if (reset) begin
        
        regwriteE    <= 1'b0;
        rescontrolE  <= 1'b0;
        ALUcontrolE  <= 4'b0000;
        wrendmE<=1'b0;
        
        RD1E        <= 32'b0;
        RD2E        <= 32'b0;
        PCE         <= 32'b0;
        RdE         <= 32'b0;
        immExtE     <= 32'b0;
        PCPLUS4E    <= 32'b0;
    end
    else begin
       
        regwriteE    <= regwriteD;
        rescontrolE  <= rescontrolD;
        ALUcontrolE  <= ALUcontrolD;

        wrendmE<=wrendmD;
        RD1E        <= RD1;
        RD2E        <= RD2;
        PCE         <= PCD;
        RdE         <= RdD;
        immExtE     <= immExtD;
        PCPLUS4E    <= PCPLUS4D;
    end
end
 
    
endmodule
