module mux(y,s,i1,i0);//4
output y;
input s;
input i1;
input i0;

not G1 (sbar,s);
and G2 (p1,sbar,i0);
or G3  (y,p1,p2);
and G4 (p2,s,i1);

endmodule