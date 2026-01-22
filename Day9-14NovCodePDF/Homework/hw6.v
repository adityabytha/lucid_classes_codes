module hw6 (q,qbar,d,e);
	input d,e;
	output q,qbar;
	
	wire dbar,a,b,q,qbar;
	
	not G1 (dbar,d);
	and G2 (a,dbar,e);
	and G3 (b,d,e);
	
	latch SR (q,qbar,a,b);
endmodule