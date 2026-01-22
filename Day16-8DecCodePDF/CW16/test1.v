module tb;
	integer a;
	
	sub S();
	
	initial a <= 6;
	
	initial #1 $display(a);
	
endmodule

module sub();
	initial tb.a=5;
endmodule