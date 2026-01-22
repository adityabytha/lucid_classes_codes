module tb;
	reg clk,rst;
	wire [6:0] cnt;
	
	hw9 dut(clk,rst,cnt);
	
	initial begin
		clk=0;
		rst=1;
		#2;
		rst=0;
		#2100;
		$finish;
	end
	always #5 clk=!clk;
	
endmodule