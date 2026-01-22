module counting1s (I,Y);//not=32,and=160,or=64,xor=32
					//32+160+64+32=288
input [7:0] I;
output [3:0] Y;
wire [3:0]S7,S6,S5,S4,S3,S2,S1;

obp G7 (4'd0,I[7],S7);//not=4,and=20,or=8,xor=4
obp G6 (S7,I[6],S6);//not=4,and=20,or=8,xor=4
obp G5 (S6,I[5],S5);//not=4,and=20,or=8,xor=4
obp G4 (S5,I[4],S4);//not=4,and=20,or=8,xor=4
obp G3 (S4,I[3],S3);//not=4,and=20,or=8,xor=4
obp G2 (S3,I[2],S2);//not=4,and=20,or=8,xor=4
obp G1 (S2,I[1],S1);//not=4,and=20,or=8,xor=4
obp G0 (S1,I[0],Y);//not=4,and=20,or=8,xor=4

endmodule