`timescale 1ns/1ps
`include"design.v"
module tb;
    parameter N=4;
    reg clk,res;
	reg mode;
    wire [N-1:0]bcd_count;
    bcd_up_down_counter dut(
		.clk(clk),
		.res(res),
		.mode(mode),
		.bcd_count(bcd_count)
		);
    always #5 clk=~clk;
    initial begin
        clk=0;
        res=1;
		mode=0;
        repeat(2) @(posedge clk);
        res=0;
		repeat(20) begin
			@(posedge clk);
			mode=$random%2;
		end
        #100;
        $finish;
    end
endmodule

