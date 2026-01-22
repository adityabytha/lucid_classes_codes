module mux2x1_3bit (Y,s,I1,I0);//12

input [2:0] I1;
output [2:0] Y;
input [2:0] I0;
input s;//lever


mux LEFT  (Y[0],s,I1[0],I0[0]);//4
mux MIDDLE(Y[1],s,I1[1],I0[1]);//4
mux RIGHT (Y[2],s,I1[2],I0[2]);//4

endmodule