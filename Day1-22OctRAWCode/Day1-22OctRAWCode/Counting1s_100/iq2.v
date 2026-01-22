module iq2 (clk,rst,q1,q2);
input clk,rst;
output q1,q2;

wire q1bar;
not G1 (q1bar,q1);

buf B1 (d1,q1bar);
buf B2 (d2,q1bar); 

dff DFF1 (clk,rst,d1,q1);
dff DFF2 (clk,rst,d2,q2);
endmodule