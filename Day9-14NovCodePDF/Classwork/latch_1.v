module latch(u,v,a,b);
	input a,b;
	output u,v;
	
	wire u,v;
	
	nand #1 G1 (u,a,v);
	nand G2 (v,b,u);
	
endmodule