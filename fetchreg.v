`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.01.2026 19:21:48
// Design Name: 
// Module Name: fetchreg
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


module fetchreg(
    input clk,
    input reset,
    input [31:0] RD,
    input [31:0] PCF,
    input [31:0] PCPLUS4F,
    output reg [31:0] instrD,
    output reg [31:0] PCD,
    output reg [31:0] PCPLUS4D
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        instrD     <= 32'b0;
        PCD        <= 32'b0;
        PCPLUS4D   <= 32'b0;
    end
    else begin
        instrD     <= RD;
        PCD        <= PCF;
        PCPLUS4D   <= PCPLUS4F;
    end
end

endmodule

