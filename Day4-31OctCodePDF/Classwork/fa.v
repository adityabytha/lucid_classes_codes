module fa(cout,sum,a,b,c);
	input a,b,c;
	output cout,sum;
	/*
	xor G1(sum,a,b);
	and G2(p1,a,b);
	and G3(p2,c,b);
	and G4(p3,a,c);
	or  G5(cout,p1,p2,p3);
	*/
	
	ha HA1(c0,s0,a,b);
	ha HA2(c1,sum,s0,c);
	ha HA3(unused,cout,c0,c1);
	
endmodule