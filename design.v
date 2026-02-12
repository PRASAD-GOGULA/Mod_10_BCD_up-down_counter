//4-bit BCD up/down counter
module bcd_up_down_counter #(parameter N=4)(
    input clk,
    input res,
    input mode,
    output reg [N-1:0]bcd_count
);
	always @(posedge clk) begin
		if(res)
			bcd_count<=0;
		else begin
			if(mode) begin
				if(bcd_count==4'd9)
					bcd_count<=0;
				else
					bcd_count<=bcd_count+1;
			end
			else begin
				if(bcd_count==4'd0)
					bcd_count<=4'd9;
				else
					bcd_count<=bcd_count-1;
			end
		end
	end
endmodule

