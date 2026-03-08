`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.01.2026 22:49:40
// Design Name: 
// Module Name: hazardunit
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


module hazardunit(
input [4:0] RS1D,
input PCsrcE,
input [4:0] RS2D,
input [4:0] RS1E,
input [4:0] RS2E,
input [4:0] RdM,
input [4:0] RdW,
input [4:0] RdE,
input RegwriteM,
input RegwriteW,
input opcode,
output FLUSHE,
output FLUSHD,
output StallD,
output StallF,
input [1:0] Resultsrc,
output  [1:0] forwardA,
output  [1:0] forwardB
    );
   
  assign  forwardA= (((RS1E==RdM)& RegwriteM)& (RS1E!=0))?2'b10:(((RS1E==RdW)& RegwriteW)& (RS1E!=0))?2'b01:2'b00;
  assign  forwardB= (((RS2E==RdM)& RegwriteM)& (RS2E!=0))?2'b10:(((RS2E==RdW)& RegwriteW)& (RS2E!=0))?2'b01:2'b00;
   assign lwStall= ( Resultsrc==2'b01)&((RS1D==RdE)|(RS2D==RdE));
   assign FLUSHE= lwStall|PCsrcE;
assign StallD=lwStall;
assign FLUSHD=PCsrcE;
assign StallF =lwStall;
   
endmodule
