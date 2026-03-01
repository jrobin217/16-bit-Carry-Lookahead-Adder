`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 12:13:24 PM
// Design Name: 
// Module Name: CLA4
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


module CLA4(
    input logic [3:0] A, B,
    input logic Ci,
    output logic [3:0] sum,
    output logic gg, pg, Co
    );
    
    logic [3:0] P, G, C;
    
    pfulladd pfa0(.A(A[0]), .B(B[0]), .C(Ci), .P(P[0]), .G(G[0]), .S(sum[0]));
    pfulladd pfa1(.A(A[1]), .B(B[1]), .C(C[0]), .P(P[1]), .G(G[1]), .S(sum[1]));
    pfulladd pfa2(.A(A[2]), .B(B[2]), .C(C[1]), .P(P[2]), .G(G[2]), .S(sum[2]));
    pfulladd pfa3(.A(A[3]), .B(B[3]), .C(C[2]), .P(P[3]), .G(G[3]), .S(sum[3]));
    
    CLA CLA0(.G(G), .P(P), .Ci(Ci), .Co(C), .gg(gg), .pg(pg));

    assign Co = C[3];
    
endmodule
