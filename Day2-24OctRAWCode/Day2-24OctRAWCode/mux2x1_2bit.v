module mux2x1_2bit (Y,s,I1,I0);

input [1:0] I1;
output [1:0] Y;
input [1:0] I0;
input s;//lever


mux LEFT  (Y[0],s,I1[0],I0[0]);
mux MIDDLE(Y[1],s,I1[1],I0[1]);


endmodule