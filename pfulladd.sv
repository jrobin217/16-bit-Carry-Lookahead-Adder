`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 11:59:31 AM
// Design Name: 
// Module Name: pfulladd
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


    module pfulladd(
    input logic A, B, C,
    output logic P, G, S
    );
    
    assign P = A ^ B;
    assign G = A & B;
    assign S = A ^ B ^ C;
    
endmodule
