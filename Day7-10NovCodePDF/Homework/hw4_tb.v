module tb;
	reg clk,rst;
	wire [6:0] cnt;
	
	hw4 dut(clk,rst,cnt);
	
	initial begin
		clk=0;
		rst=1;
		#2;
		rst=0;
	end
	
	initial begin
		#2000;
		$finish;
	end
	always #5 clk = !clk;
	
endmodule