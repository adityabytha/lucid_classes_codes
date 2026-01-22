module tb;
	reg clk,rst,inc,dec;
	wire [2:0] cnt;
	
	incdeccnt dut(clk,rst,inc,dec,cnt);
	
	initial begin
		clk=0;rst=1;inc=0;dec=0;
		@(posedge clk);
		rst=0;
	end
	
	always #5 clk=!clk;
	
	initial begin
		repeat(4) @(negedge clk);
		inc=1;@(negedge clk);inc=0;
		repeat(4) @(negedge clk);
		dec=1;@(negedge clk);dec=0;
		
		repeat(5) @(negedge clk);
		{inc,dec}=2'b11;@(negedge clk);{inc,dec}=2'b00;
		repeat(10) begin
			inc=1;@(negedge clk);inc=0;
			repeat($urandom_range(3,8))@(negedge clk);
		end
		repeat(10) begin
			dec=1;@(negedge clk);dec=0;
			repeat($urandom_range(3,8))@(negedge clk);
		end
		$finish;
	end
	
endmodule