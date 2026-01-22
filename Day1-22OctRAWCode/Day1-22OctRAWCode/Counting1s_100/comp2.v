module comp2 (gt,eq,lt,A,B);//22
input [1:0] A,B;
output gt,eq,lt;

comp1 G1 (a,b,c,A[1],B[1]);//5
comp1 G2 (d,e,f,A[0],B[0]);//5
mux3 M3 ({gt,eq,lt},b,{d,e,f},{a,b,c});//12
endmodule