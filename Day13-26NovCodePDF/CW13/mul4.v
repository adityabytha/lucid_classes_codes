module mul4 (Y,A,B);
	input [3:0] A,B;
	output [7:0] Y;
	
	and G00 (p00,A[0],B[0]);
	and G10 (p10,A[1],B[0]);
	and G20 (p20,A[2],B[0]);
	and G30 (p30,A[3],B[0]);
	
	and G01 (p01,A[0],B[1]);
	and G11 (p11,A[1],B[1]);
	and G21 (p21,A[2],B[1]);
	and G31 (p31,A[3],B[1]);
	
	and G02 (p02,A[0],B[2]);
	and G12 (p12,A[1],B[2]);
	and G22 (p22,A[2],B[2]);
	and G32 (p32,A[3],B[2]);
	
	and G03 (p03,A[0],B[3]);
	and G13 (p13,A[1],B[3]);
	and G23 (p23,A[2],B[3]);
	and G33 (p33,A[3],B[3]);
	
	assign Y[0] = p00;
	ha col1(c1,Y[1],p10,p01);
	four col2(c3,c2,Y[2],p20,p11,p02,c1);
	five col3(c5,c4,Y[3],p30,p21,p12,p03,c2);
	five col4(c7,c6,Y[4],p31,p22,p13,c3,c4);
	four col5(c9,c8,Y[5],p32,p23,c5,c6);
	fa   col6(c10,Y[6],p33,c7,c8);
	ha   col7(unused,Y[7],c9,c10);
	
endmodule