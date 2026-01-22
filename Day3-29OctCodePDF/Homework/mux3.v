module mux3(Y,s,I1,I0);
	input [2:0] I1,I0;
	output [2:0] Y;
	input s;
	
	mux LEFT  (Y[0],s,I1[0],I0[0]);
	mux MIDDLE(Y[1],s,I1[1],I0[1]);
	mux RIGHT (Y[2],s,I1[2],I0[2]);
	
endmodule