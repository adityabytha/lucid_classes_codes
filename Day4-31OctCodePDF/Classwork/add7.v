module add7(S,A,B);
	input [6:0] A,B;
	output [6:0] S;
	
	fa G0(c0,S[0],A[0],B[0],1'b0);
	fa G1(c1,S[1],A[1],B[1],c0);
	fa G2(c2,S[2],A[2],B[2],c1);
	fa G3(c3,S[3],A[3],B[3],c2);
	fa G4(c4,S[4],A[4],B[4],c3);
	fa G5(c5,S[5],A[5],B[5],c4);
	fa G6(c6,S[6],A[6],B[6],c5);
	
endmodule