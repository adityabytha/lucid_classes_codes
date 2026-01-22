module tb;
	reg clk,d;
	wire q,qbar;
	
	dff dut(clk,d,q,qbar);
	
	initial clk=0;
	always #5 clk=!clk;
	
	initial begin
		repeat(200) begin
			d=$random;
			#3;
		end
		$finish;
	end
endmodule