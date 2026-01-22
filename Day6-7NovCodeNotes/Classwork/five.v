module five(cout1,cout0,sum,a,b,c,d,e);
	input a,b,c,d,e;
	output cout1,cout0,sum;
	
	four G1(c1,c0,s0,a,b,c,d);
	ha HA1(c2,sum,s0,e);
	ha HA2(c3,cout0,c0,c2);
	ha HA3(unused,cout1,c1,c3);
	
endmodule