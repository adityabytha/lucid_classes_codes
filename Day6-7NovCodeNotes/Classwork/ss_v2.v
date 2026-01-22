module ss_v2(Y,A,B);
	input signed [3:0] A,B;
	output signed [4:0] Y;
	
	assign Y = A-B;
	
endmodule