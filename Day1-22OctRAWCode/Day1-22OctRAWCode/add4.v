module add4 (S,A,B);//not=0,and=12,or=4,xor=4
input [3:0]A,B;
output [3:0] S;
fa G0 (c0,S[0],A[0],B[0],1'b0);//not=0,and=3,or=1,xor=1
fa G1 (c1,S[1],A[1],B[1],c0);//not=0,and=3,or=1,xor=1
fa G2 (c2,S[2],A[2],B[2],c1);//not=0,and=3,or=1,xor=1
fa G3 (c3,S[3],A[3],B[3],c2);//not=0,and=3,or=1,xor=1

endmodule