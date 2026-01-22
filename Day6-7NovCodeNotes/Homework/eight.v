module eight(cout2,cout1,cout0,sum,a,b,c,d,e,f,g,h);
	input a,b,c,d,e,f,g,h;
	output cout2,cout1,cout0,sum;
	
	seven SEV(c1,c0,s0,a,b,c,d,e,f,g);
	ha HA1(c2,sum,s0,h);
	ha HA2(c3,cout0,c0,c2);
	ha HA3(cout2,cout1,c1,c3);
	
endmodule  //1000