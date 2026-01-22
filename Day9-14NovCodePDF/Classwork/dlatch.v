module dlatch(q,qbar,d,e);
	input d,e;
	output q,qbar;
	
	wire dbar,ebar,a,b,q,qbar;
	
	not G1(dbar,d);
	not G2(ebar,e);
	or G3 (a,dbar,ebar);
	or G4 (b,d,ebar);
	
	latch SR(q,qbar,a,b);
	
endmodule