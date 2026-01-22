module tb;
	reg clk,rst;
	wire [1:0] cnt;
	
	repeat5_012 dut(clk,rst,cnt);
	
	always #5 clk=!clk;
	initial clk = 0;
	initial begin
		rst =1;
		#2;
		rst=0;
		#200;
		$finish;
	end
endmodule