module six(cout1,cout0,sum,a,b,c,d,e,f);
	input a,b,c,d,e,f;
	output cout1,cout0,sum;
	
	five FIVE(c1,c0,s0,a,b,c,d,e);
	ha HA1(c2,sum,s0,f);
	ha HA2(c3,cout0,c0,c2);
	ha HA3(unused,cout1,c1,c3);
	
endmodule