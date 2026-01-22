module tb;
	reg clk,rst;
	wire [4:0] hrs,day;
	wire [5:0] min,sec;
	
	hw12 dut(clk,rst,day,hrs,min,sec);
	
	initial begin
		clk=0;rst=1;
		@(posedge clk);
		rst=0;
		repeat(87000) @(posedge clk);
		$finish;
	end
	always #5 clk=!clk;
endmodule