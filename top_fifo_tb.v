////`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 20:01:03
// Design Name: 
// Module Name: top_fifo_tb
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


module top_fifo_tb(

    );
    reg clk,rst;
    
     reg [7:0] data_in;
    

   
    wire [7:0] data_out;
    wire full;
    wire empty;
    
    top_fifo dut(clk,rst,data_in,data_out);
    
    initial begin
    {clk,rst,data_in} = 0;
    end 
    
    always #5 clk = ~clk;
    
    initial 
     begin 
     rst = 1;
     #10;
     rst = 0;
    
   
     data_in = 5;
  #10;
 
 
   data_in = 10;
   #10;
  
  data_in = 50;
 
   #100;

   
   $finish;
   
   end 
  
     
     
    
endmodule