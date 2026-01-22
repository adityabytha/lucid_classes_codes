module tb;
	reg clk,rst;
	wire [6:0] cnt;
	
	mod100_skip13 dut(clk,rst,cnt);
	
	initial begin
		clk = 0;
		rst = 1;
		#2;
		rst = 0;
	end
	
	initial begin
		repeat(250) begin
			#5 clk = !clk;
		end
	end
endmodule