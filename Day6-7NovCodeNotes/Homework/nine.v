module nine(cout2,cout1,cout0,sum,a,b,c,d,e,f,g,h,i);
	input a,b,c,d,e,f,g,h,i;
	output cout2,cout1,cout0,sum;
	
	eight EIGHT(c2,c1,c0,s0,a,b,c,d,e,f,g,h);
	ha HA1(c3,sum,s0,i);
	ha HA2(c4,cout0,c0,c3);
	ha HA3(c5,cout1,c1,c4);
	ha HA4(unused,cout2,c5,c2);
	
endmodule