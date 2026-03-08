`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.01.2026 19:21:48
// Design Name: 
// Module Name: exereg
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


module exereg(
input reset,
input clk,
input regwriteE,
input [1:0] rescontrolE,
input wrendmE,
input [31:0] ALUresult,
input [31:0] RD2E,
input [4:0] RdE,
input [31:0] PCPLUS4E,
output reg  regwriteM,
output reg  [1:0] rescontrolM,
output reg wrendmM,
output reg [31:0] ALUresultM,
output reg [31:0] writedataM, // should be connected to the RD2E
output reg[4:0] RdM,
output reg [31:0] PCPLUS4M
    );
    always @(posedge clk or posedge reset) begin
    if (reset) begin
        
        regwriteM   <= 1'b0;
        rescontrolM <= 2'b00;
        wrendmM     <= 1'b0;

        
        ALUresultM  <= 32'b0;
        writedataM <= 32'b0;
        RdM         <= 5'b0;
        PCPLUS4M    <= 32'b0;
    end
    else begin
        
        regwriteM   <= regwriteE;
        rescontrolM <= rescontrolE;
        wrendmM     <= wrendmE;

        
        ALUresultM  <= ALUresult;
        writedataM <= RD2E;      
        RdM         <= RdE;
        PCPLUS4M    <= PCPLUS4E;
    end
end

endmodule
