module comp4(gt,eq,lt,a3,a2,a1,a0,b3,b2,b1,b0);
	input a3,a2,a1,a0,b3,b2,b1,b0;
	output gt,eq,lt;
	wire [2:0]m1;
	
	comp2 C1(a,b,c,a3,a2,b3,b2);
	comp2 C2(d,e,f,a1,a0,b1,b0);
	mux3  M1(m1,c,3'b001,{d,e,f});
	mux3  M2({gt,eq,lt},a,3'b100,m1);
	
endmodule
	
	