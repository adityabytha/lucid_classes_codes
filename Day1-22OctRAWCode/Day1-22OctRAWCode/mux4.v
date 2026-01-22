module mux4 (Y,s,I1,I0);
input [3:0] I1,I0;//not=4,and=8,or=4
output [3:0] Y;
input s;

mux G0(Y[0],s,I1[0],I0[0]);//not=1,and=2,or=1
mux G1 (Y[1],s,I1[1],I0[1]);//not=1,and=2,or=1
mux G2 (Y[2],s,I1[2],I0[2]);//not=1,and=2,or=1
mux G3 (Y[3],s,I1[3],I0[3]);//not=1,and=2,or=1

endmodule