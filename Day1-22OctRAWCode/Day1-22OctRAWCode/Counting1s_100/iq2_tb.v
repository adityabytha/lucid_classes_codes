module tb;
reg clk,rst;
wire q1,q2;

iq2 KABALI (clk,rst,q1,q2);

always #5 clk=!clk;

initial
	begin
	clk=0;
	rst=1;
	#2;
	rst=0;
	#200;
	$finish;
	end
	
endmodule
