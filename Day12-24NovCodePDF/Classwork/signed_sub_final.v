module signed_sub_final(Y,A,B);
	input signed [3:0] A,B;
	output wire signed  [4:0] Y;
	
	assign Y=A-B;
endmodule