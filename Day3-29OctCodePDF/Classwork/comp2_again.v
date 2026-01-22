module comp2(gt,eq,lt,a1,a0,b1,b0);
	input a1,a0,b1,b0;
	output gt,eq,lt;
	
	wire [2:0]B1;
	
	comp1 TENS (a,b,c,a1,b1);
	comp1 UNITS(d,e,f,a0,b0);
	mux3  M1(B1,c,3'b001,{d,e,f});
	mux3  M2({gt,eq,lt},a,3'b100,B1);
	
endmodule