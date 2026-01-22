module fa (cout,sum,a,b,c);
input a,b,c;//madhu, kiran
output cout,sum;

or G5 (cout,p1,p2,p3);
and G2 (p1,a,b);
and G3 (p2,b,c);
xor G1 (sum,a,b,c);
and G4 (p3,c,a);


endmodule