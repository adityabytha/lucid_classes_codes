module tb;
	reg clk,rst;
	wire [3:0] cnt;
	
	fibbo dut(clk,rst,cnt);
	
	initial begin
		clk=0;
		rst=1;
		#2;
		rst=0;
		#1000;
		$finish;
	end
	always #5 clk=!clk;
	
endmodule