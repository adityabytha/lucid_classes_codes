module tb;
reg a,b;
wire q,qbar;

latch KABALI (q,qbar,a,b);

initial
	begin
	a=0;b=0;
	#1;
	$display (a,b,,q,qbar);
	end
endmodule
//preaching
