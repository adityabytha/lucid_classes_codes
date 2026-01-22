module comp8(gt,eq,lt,A,B);
	input [7:0] A,B;
	output gt,eq,lt;
	
	assign gt = A > B;
	assign eq = A == B;
	assign lt = A < B;
	
endmodule