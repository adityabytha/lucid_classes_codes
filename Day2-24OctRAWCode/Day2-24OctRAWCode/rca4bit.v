module rca4bit (cout,S,A,B);
input[3:0] A,B;
output [3:0]S;
output cout;

//wire c0,c1,c2,cout;//optional
wire [3:0] S;//mandatory

fa FA0(c0,S[0],A[0],B[0],1'b0);
fa FA1(c1,S[1],A[1],B[1],c0);
fa FA2(c2,S[2],A[2],B[2],c1);
fa FA3(cout,S[3],A[3],B[3],c2);

endmodule