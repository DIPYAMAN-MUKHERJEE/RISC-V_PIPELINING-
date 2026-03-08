`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2025 20:42:17
// Design Name: 
// Module Name: extention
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


module pcbeq(
input [31:0] immExt,
input [31:0] PC,
output [31:0] PCtarget
    );
   assign PCtarget = PC+immExt; 
endmodule
