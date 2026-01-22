module latch_wm(q,qbar,m,n);
	input m,n;
	output q,qbar;
	
	wire mbar,nbar,a,b,q,qbar;
	
	not G1 (nbar,n);
	not G2 (mbar,m);
	or  G3 (a,m,nbar);
	or  G4 (b,mbar,n);
	
	latch L1 (q,qbar,a,b);
	
endmodule