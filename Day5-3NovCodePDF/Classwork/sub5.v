module sub5(diff,A,B);
	input [4:0] A,B;
	output [4:0] diff;
	
	wire [4:0] B1comp,B2comp,diff;
	
	assign B1comp = ~B;
	assign B2comp = B1comp +1;
	assign diff = A + B2comp;
	
	//assign diff = (A-B);
endmodule