module counting8(Y,I);
	input [7:0] I;
	output [3:0] Y;
	wire [3:0] S7,S6,S5,S4,S3,S2,S1;
	
	obp BIT7(S7,I[7],4'd0);
	obp BIT6(S6,I[6],S7);
	obp BIT5(S5,I[5],S6);
	obp BIT4(S4,I[4],S5);

	obp BIT3(S3,I[3],S4);
	obp BIT2(S2,I[2],S3);
	obp BIT1(S1,I[1],S2);
	obp BIT0(Y,I[0],S1);
	
	
endmodule