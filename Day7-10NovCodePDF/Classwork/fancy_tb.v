module tb;
	reg clk,rst;
	wire [6:0] cnt;
	
	fancy dut(clk,rst,cnt);
	
	initial begin
		clk = 0;
		rst = 1;
		#2;
		rst = 0;
	end
	always #5 clk=!clk;
	
	initial begin
		#2000;
		$finish;
	end
endmodule
