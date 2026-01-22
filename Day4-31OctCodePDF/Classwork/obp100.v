module obp100(sout,cb,sin);
	input [6:0] sin;
	input cb;
	output [6:0] sout;
	wire [6:0] T,sout;
	assign T = sin+1;
	assign sout = cb ? T : sin;
	
endmodule