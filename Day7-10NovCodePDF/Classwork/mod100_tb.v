module tb;
	reg clk,rst;
	wire [6:0] cnt;
	
	mod100 dut(clk,rst,cnt);
	
	initial begin
		rst=1;
		#2;
		rst=0;
	end
	
	initial begin
		repeat(105) begin
			clk=0;
			#5;
			clk=1;
			#5;
		end
	end
endmodule