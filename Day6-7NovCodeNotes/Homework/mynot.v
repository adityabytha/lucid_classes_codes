module mynot(y,i);
	input i;
	output y;
	
	pmos(y,1'b1,i);
	nmos(y,1'b0,i);
	
endmodule