module comp4 (gt,eq,lt,A,B);//56
input [3:0] A,B;
output gt,eq,lt;

comp2 G1 (a,b,c,A[3:2],B[3:2]);//22
comp2 G2 (d,e,f,A[1:0],B[1:0]);//22
mux3 M3 ({gt,eq,lt},b,{d,e,f},{a,b,c});//12
endmodule