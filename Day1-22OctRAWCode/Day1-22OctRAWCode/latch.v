module latch (q,qbar,a,b);
input a,b;
output q,qbar;

nand G1 (q,   a,qbar);
nand G2 (qbar,q,b   );

endmodule