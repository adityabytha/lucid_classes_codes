module myxor(y,a,b);
	input a,b;
	output y;
	
	mynot G1(abar,a);
	mynot G2(bbar,b);
	myand G3(t1,abar,b);
	myand G4(t2,a,bbar);
	mynot G5(p1,t1);
	mynot G6(p2,t2);
	mynand G7(y,p1,p2);
	
endmodule