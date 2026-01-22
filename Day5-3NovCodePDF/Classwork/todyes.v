module todyes(yes,tod);
	input [4:0] tod;
	output [4:0] yes;
	wire [4:0] b1,yes;
	
	assign b1 = tod - 5'd1;
	assign s1 = tod == 1'd1;
	assign yes = s1 ? 5'd30 : b1;
	
endmodule