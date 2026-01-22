module tb;
	
	reg clk,rst;
	wire [5:0] cnt;
	
	hw5 dut(clk,rst,cnt);
	
	initial clk=0;
	always #5 clk=!clk;
	
	initial begin
		rst=1;
		#2;
		rst=0;
		#250;
		$finish;
	end
endmodule