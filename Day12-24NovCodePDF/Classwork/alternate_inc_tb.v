module tb;
	reg clk,rst,inc;
	wire [2:0] cnt;
	
	alternate_inc dut(clk,rst,inc,cnt);
	
	always #5 clk=!clk;
	
	initial begin
		clk=0;rst=1;inc=0;
		@(posedge clk);
		rst=0;
	end
	
	initial begin
		repeat(3) @(negedge clk);
		repeat(5) begin
			inc=1;@(negedge clk);inc=0;
			repeat(5) @(negedge clk);
		end
		$finish;
	end
endmodule