module obp (Si,cb,So);//not=4,and=20,or=8,xor=4
input [3:0] Si;
input cb;
output [3:0] So;

wire [3:0]Sip1;
add4 A4 (Sip1,Si,4'b0001);//not=0,and=12,or=4,xor=4
mux4 M4 (So,cb,Sip1,Si);//not=4,and=8,or=4

endmodule