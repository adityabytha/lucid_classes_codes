module tb;
	reg clk,rst;
	wire [2:0] cnt;
	
	hw10 dut(clk,rst,cnt);
	
	initial begin
		clk=0;rst=1;
		@(posedge clk);
		rst=0;
	end
	
	always #5 clk=!clk;
	
	initial begin
		repeat(2000) @(posedge clk);
		$finish;
	end
	
endmodule