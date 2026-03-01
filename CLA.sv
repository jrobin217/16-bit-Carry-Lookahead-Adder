`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 01:08:01 PM
// Design Name: 
// Module Name: CLA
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


module CLA(
    input logic [3:0] G, P, 
    input logic Ci,
    output logic [3:0] Co, 
    output logic gg, pg
    );
         
    assign Co[0] = G[0] | P[0]&Ci;
    assign Co[1] = G[1] | P[1]&G[0] | P[1]&P[0]&Ci;
    assign Co[2] = G[2] | P[2]&G[1] | P[2]&P[1]&G[0] | P[2]&P[1]&P[0]&Ci;
    assign Co[3] = G[3] | P[3]&G[2] | P[3]&P[2]&G[1] | P[3]&P[2]&P[1]&G[0] | P[3]&P[2]&P[1]&P[0]&Ci;   
      
    assign pg = P[0]&P[1]&P[2]&P[3];
    assign gg = G[3] | P[3]&G[2] | P[3]&P[2]&G[1] | P[3]&P[2]&P[1]&P[0]&G[0];
    
endmodule
