module todtom(tod,tom,err);
	input [4:0] tod;
	output [4:0] tom;
	output err;
	
	wire [4:0] d;
	
	assign d = tod + 1;
	
	assign m = tod == 30;
	
	assign tom = m ? 1 : d;
	
	assign e1 = tod == 0;
	assign e2 = tod == 31;
	or G1(err,e1,e2);
	
endmodule