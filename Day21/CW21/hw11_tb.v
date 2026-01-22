module tb;
	reg clk=0;
	reg rst=0;
	wire [3:0] hun,ten,unit;
	
	initial #43 rst=1;
	
	hw11 dut (clk,rst,hun,ten,unit);
	
	always #5 clk=!clk;
	
	initial begin
		repeat(2000) @(posedge clk);
		$finish;
	end
endmodule