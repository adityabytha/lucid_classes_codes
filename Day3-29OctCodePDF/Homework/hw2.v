//HW2: Extend the comp4.v code which is taught in yesterdays class to comp8
module hw2 (gt,eq,lt,A,B);
	input [7:0] A,B;
	output gt,eq,lt;

	wire [2:0] t1;
	comp4 C1(a,b,c,A[7],A[6],A[5],A[4],B[7],B[6],B[5],B[4]);
	comp4 C2(d,e,f,A[3],A[2],A[1],A[0],B[3],B[2],B[1],B[0]);
	mux3  M1(t1,c,3'b001,{d,e,f});
	mux3  M2({gt,eq,lt},a,3'b100,t1);

endmodule