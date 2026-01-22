module mul8 (Y,A,B);
	input [7:0] A,B;
	output [16:0] Y;
	wire [16:0] Y;
	
	`ifdef DIRECT_MUL8
		`include "gen.txt"
		assign Y[0] = p00;
			ha   HA0  (c0,Y[1],p10,p01);
			four FOUR0(c2,c1,Y[2],p20,p11,p02,c0);
			five FIVE0(c4,c3,Y[3],p30,p21,p12,p03,c1);
			seven SEV0(c6,c5,Y[4],p40,p31,p22,p13,p04,c2,c3);
			eight EIG0(c9,c8,c7,Y[5],p50,p41,p32,p23,p14,p05,c4,c5);
			nine NINE0(c12,c11,c10,Y[6],p60,p51,p42,p33,p24,p15,p06,c6,c7);
			ten TEN0  (c15,c14,c13,Y[7],p70,p61,p52,p43,p34,p25,p16,p07,c8,c10);
			ten TEN1  (c18,c17,c16,Y[8],p71,p62,p53,p44,p35,p26,p17,c9,c11,c13);
			nine NINE1(c21,c20,c19,Y[9],p72,p63,p54,p45,p36,p27,c12,c14,c16);
			eight EIG1(c24,c23,c22,Y[10],p73,p64,p55,p46,p37,c15,c17,c19);
			seven SEV1(c26,c25,Y[11],p74,p65,p56,p47,c18,c20,c22);
			six SIX1  (c28,c27,Y[12],p75,p66,p57,c21,c23,c25);
			five FIVE1(c30,c29,Y[13],p76,p67,c24,c26,c27);
			fa FA1    (c31,Y[14],p77,c28,c29);
			ha HA1    (Y[16],Y[15],c30,c31);
	`endif
	`ifdef WITH_MUL4
		wire [7:0] Y3030,Y7430,Y3074,Y7474;
		wire [15:0] Y3030_0shift,Y7430_4shift,Y3074_4shift,Y7474_8shift;
		mul4 Mul1 (Y3030,A[3:0],B[3:0]);
		mul4 Mul2 (Y7430,A[7:4],B[3:0]);
		mul4 Mul3 (Y3074,A[3:0],B[7:4]);
		mul4 Mul4 (Y7474,A[7:4],B[7:4]);
		
		assign Y3030_0shift = Y3030;
		assign Y3074_4shift = Y3074 << 4;
		assign Y7430_4shift = {Y7430,4'b0000};
		assign Y7474_8shift = Y7474 << 8;
		
		assign Y = {Y3030_0shift+Y7430_4shift+Y3074_4shift+Y7474_8shift};
	`endif
	
endmodule