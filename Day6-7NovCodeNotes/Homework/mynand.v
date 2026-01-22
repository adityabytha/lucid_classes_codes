module mynand(y,a,b);
	input a,b;
	output y;
	
	pmos(y,1'b1,a);
	pmos(y,1'b1,b);
	
	nmos(t1,1'b0,a);
	nmos(y,t1,b);
	
endmodule