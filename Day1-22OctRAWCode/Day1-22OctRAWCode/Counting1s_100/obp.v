module obp (Si,cb,So);//63
input [6:0] Si;
input cb;
output [6:0] So;

wire [6:0]Sip1;
add7 A7 (Sip1,Si,7'd1);//35
mux7 M7 (So,cb,Sip1,Si);//28

endmodule