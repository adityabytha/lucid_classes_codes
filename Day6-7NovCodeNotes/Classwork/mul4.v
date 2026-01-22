module mul4(Y,A,B);
	input [3:0] A,B;
	output [8:0] Y;
	
	`ifdef STRUCTURAL
	and G1 (p00,A[0],B[0]);
	and G2 (p10,A[1],B[0]);
	and G3 (p01,A[0],B[1]);
	and G4 (p20,A[2],B[0]);
	and G5 (p11,A[1],B[1]);
	and G6 (p02,A[0],B[2]);
	and G7 (p30,A[3],B[0]);
	and G8 (p21,A[2],B[1]);
	and G9 (p12,A[1],B[2]);
	and G10(p03,A[0],B[3]);
	and G11(p31,A[3],B[1]);
	and G12(p22,A[2],B[2]);
	and G13(p13,A[1],B[3]);
	and G14(p32,A[3],B[2]);
	and G15(p23,A[2],B[3]);
	and G16(p33,A[3],B[3]);
	
	assign Y[0] = p00;
	ha   G17(c0,Y[1],p10,p01);
	four G18(c2,c1,Y[2],p20,p11,p02,c0);
	five G19(c4,c3,Y[3],p30,p21,p12,p03,c1);
	five G20(c6,c5,Y[4],p31,p22,p13,c2,c3);
	four G21(c8,c7,Y[5],p32,p23,c4,c5);
	fa   G22(c9,Y[6],p33,c6,c7);
	ha   G23(Y[8],Y[7],c8,c9);
	`endif
	
	`ifdef DATAFLOW
		assign Y = A*B;
	`endif
	
	`ifdef TRANSISTOR
		
	myand G1 (p00,A[0],B[0]);
	myand G2 (p10,A[1],B[0]);
	myand G3 (p01,A[0],B[1]);
	myand G4 (p20,A[2],B[0]);
	myand G5 (p11,A[1],B[1]);
	myand G6 (p02,A[0],B[2]);
	myand G7 (p30,A[3],B[0]);
	myand G8 (p21,A[2],B[1]);
	myand G9 (p12,A[1],B[2]);
	myand G10(p03,A[0],B[3]);
	myand G11(p31,A[3],B[1]);
	myand G12(p22,A[2],B[2]);
	myand G13(p13,A[1],B[3]);
	myand G14(p32,A[3],B[2]);
	myand G15(p23,A[2],B[3]);
	myand G16(p33,A[3],B[3]);
	
	assign Y[0] = p00;
	ha   G17(c0,Y[1],p10,p01);
	four G18(c2,c1,Y[2],p20,p11,p02,c0);
	five G19(c4,c3,Y[3],p30,p21,p12,p03,c1);
	five G20(c6,c5,Y[4],p31,p22,p13,c2,c3);
	four G21(c8,c7,Y[5],p32,p23,c4,c5);
	fa   G22(c9,Y[6],p33,c6,c7);
	ha   G23(Y[8],Y[7],c8,c9);
		
	`endif
	
endmodule
	
	