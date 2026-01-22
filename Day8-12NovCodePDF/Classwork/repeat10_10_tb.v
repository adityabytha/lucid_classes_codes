module tb;
	reg clk,rst;
	wire [3:0] hun,tens,units;
	
	repeat10_10 dut(clk,rst,hun,tens,units);
	
	always #5 clk=!clk;
	initial clk = 0;
	
	initial begin
		rst=1;
		#2;
		rst=0;
		#11000;
		$finish;
	end
	
	always@(negedge clk) begin
		$display(hun,":",tens,":",units);
	end
endmodule