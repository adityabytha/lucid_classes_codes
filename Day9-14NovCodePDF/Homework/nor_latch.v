module latch(q,qbar,a,b);
	input a,b;
	output q,qbar;
	
	wire q,qbar;
	
	nor #1 G1 (q,a,qbar);
	nor G2 (qbar,b,q);
	
endmodule