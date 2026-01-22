module myand(y,a,b);
	input a,b;
	output y;
	
	mynand G1(t1,a,b);
	mynot  G2(y,t1);
	
endmodule