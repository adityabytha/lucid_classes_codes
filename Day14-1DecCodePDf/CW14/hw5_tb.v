module tb;
	reg clk,rst;
	wire [5:0] cnt;
	
	hw5 dut (clk,rst,cnt);
	
	always #5 clk=~clk;
	
	initial begin
		clk = 0;
		rst =1;
		#2; 
		rst = 0;
	end
endmodule