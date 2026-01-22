module fa (cout,sum,a,b,c);//not=0,and=3,or=1,xor=1
input a,b,c;
output cout,sum;

xor G1 (sum,a,b,c);
and G2 (p1,a,b);
and G3 (p2,c,b);
and G4 (p3,a,c);
or G5 (cout,p1,p2,p3);
endmodule