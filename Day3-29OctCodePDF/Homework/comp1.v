module comp1(gt,eq,lt,a,b);
input a,b;
output gt,eq,lt;

not G1(abar,a);
not G2(bbar,b);
and G3(gt,a,bbar);
and G4(lt,abar,b);

and G5(p1,a,b);
and G6(p2,abar,bbar);
or  G7(eq,p1,p2);

endmodule