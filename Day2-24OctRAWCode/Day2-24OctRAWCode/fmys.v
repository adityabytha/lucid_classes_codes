module fmys (y1,y0,f,m,y,s);
output y1,y0;
input f,m,y,s;

wire [1:0]T1; //mandatory
wire [1:0] T2; //mandatory
wire [1:0] T3; //mandatory
mux2x1_2bit SAHRUKH(T1,s,2'b00,2'b10);
mux2x1_2bit AMIR   (T2,y,2'b01,T1);
mux2x1_2bit SANJAY (T3,m,2'b10,T2);
mux2x1_2bit SAIF   ({y1,y0},f,2'b11,T3);


endmodule