module eightxthree_msbpe(y2,y1,y0,f1,m1,b1,s1,f,m,y,s);//96
input f1,m1,b1,s1,f,m,y,s;
output y2,y1,y0;

wire [2:0] T1,T2,T3,T4,T5,T6,T7;

mux2x1_3bit M1(T1,s,3'b000,3'b001);//12
mux2x1_3bit M2(T2,y,3'b001,T1);//12
mux2x1_3bit M3(T3,m,3'b010,T2);//12
mux2x1_3bit M4(T4,f,3'b011,T3);//12
mux2x1_3bit M5(T5,s1,3'b100,T4);//12
mux2x1_3bit M6(T6,b1,3'b101,T5);//12
mux2x1_3bit M7(T7,m1,3'b110,T6);//12
mux2x1_3bit M8({y2,y1,y0},f1,3'b111,T7);//12

endmodule