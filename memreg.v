`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.01.2026 19:21:48
// Design Name: 
// Module Name: memreg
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


module memreg(
input reset,
input clk,
input RegwriteM,
input [1:0] rescontrolM,
input [31:0] ALUresultM,
input [31:0] RD, // this is the one from the DATA MEMORY 
input [4:0] RdM,
input [31:0] PCPLUS4M,
output reg RegwriteW,
output reg [1:0] rescontrolW,
output reg [31:0] ALUresultW,
output reg [31:0] Readdata,// should be connected to the RD
output reg [31:0] PCPLUS4W,
output reg [4:0] RdW
    );
    always @(posedge clk or posedge reset) begin
    if (reset) begin
        RegwriteW   <= 1'b0;
        rescontrolW <= 2'b00;
        ALUresultW  <= 32'b0;
        Readdata    <= 32'b0;
        PCPLUS4W    <= 32'b0;
        RdW         <= 5'b0;
    end
    else begin
        RegwriteW   <= RegwriteM;
        rescontrolW <= rescontrolM;
        ALUresultW  <= ALUresultM;
        Readdata    <= RD;          
        PCPLUS4W    <= PCPLUS4M;
        RdW         <= RdM;
    end
end

endmodule
