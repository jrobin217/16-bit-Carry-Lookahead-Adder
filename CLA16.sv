`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 12:43:30 PM
// Design Name: 
// Module Name: CLA16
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


    module CLA16(
    input logic [15:0] A, B,
    input logic Ci,
    output logic [15:0] sum,
    output logic Co
    );
    
    logic [3:0] gg, pg, cblock;
    
    CLA4 cla0(.A(A[3:0]), .B(B[3:0]), .Ci(Ci), .sum(sum[3:0]), .gg(gg[0]), .pg(pg[0]), .Co(cblock[0]));
    CLA4 cla1(.A(A[7:4]), .B(B[7:4]), .Ci(cblock[0]), .sum(sum[7:4]), .gg(gg[1]), .pg(pg[1]), .Co(cblock[1]));
    CLA4 cla2(.A(A[11:8]), .B(B[11:8]), .Ci(cblock[1]), .sum(sum[11:8]), .gg(gg[2]), .pg(pg[2]), .Co(cblock[2]));
    CLA4 cla3(.A(A[15:12]), .B(B[15:12]), .Ci(cblock[2]), .sum(sum[15:12]), .gg(gg[3]), .pg(pg[3]), .Co(cblock[3]));
    
    assign Co = cblock[3];
    
endmodule
