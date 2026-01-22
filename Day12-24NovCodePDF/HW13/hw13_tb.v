module tb;
	reg clk,rst;
	wire [4:0] hrs,day;
	wire [5:0] min,sec;
	
	hw13 dut(clk,rst,day,hrs,min,sec);
	
	initial begin
		clk=0;rst=1;
		@(posedge clk);
		rst=0;
		repeat(2628000) @(posedge clk);
		repeat(2728000) @(posedge clk);
		$finish;
	end
	always #5 clk=!clk;
endmodule