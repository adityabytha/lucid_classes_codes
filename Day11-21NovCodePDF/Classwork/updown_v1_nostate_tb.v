module tb;
	reg clk,rst;
	wire [2:0] cnt;
	
	updown_v1_nostate dut(clk,rst,cnt);
	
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