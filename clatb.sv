`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/03/2026 06:42:25 PM
// Design Name: 
// Module Name: CLAtb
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


module CLAtb();

    logic [15:0] A, B, sum;
    logic Ci, Co;

    CLA16 CLAtb(.A(A), .B(B), .Ci(Ci), .sum(sum), .Co(Co));
    
    initial begin
    $display("A B CI sum Co");
    
    A=16'h0000; B=16'h0000; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h0001; B=16'h0001; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h0000; B=16'h0000; Ci=1; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h0001; B=16'h0001; Ci=1; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h000F; B=16'h0001; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h00FF; B=16'h0001; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'hFFFF; B=16'h0001; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'hFFFF; B=16'hFFFF; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'hAAAA; B=16'h5555; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h1234; B=16'h4321; Ci=0; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    A=16'h8000; B=16'h8000; Ci=1; #10;
    $display("A=%h B=%h Ci=%b sum=%h Co=%b", A,B,Ci,sum,Co);
    
    $finish;
    
    end
    
endmodule
