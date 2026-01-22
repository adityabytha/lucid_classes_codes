module mux7 (Y,s,I1,I0);//28
input [6:0] I1,I0;
output [6:0] Y;
input s;

mux G0(Y[0],s,I1[0],I0[0]);//4
mux G1 (Y[1],s,I1[1],I0[1]);//4
mux G2 (Y[2],s,I1[2],I0[2]);//not=1,and=2,or=1
mux G3 (Y[3],s,I1[3],I0[3]);//not=1,and=2,or=1
mux G4 (Y[4],s,I1[4],I0[4]);//not=1,and=2,or=1
mux G5 (Y[5],s,I1[5],I0[5]);//not=1,and=2,or=1
mux G6 (Y[6],s,I1[6],I0[6]);//not=1,and=2,or=1

endmodule