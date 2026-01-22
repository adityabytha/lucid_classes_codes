module obp(sout,cb,sin);
	input [3:0] sin;
	input cb;
	output [3:0] sout;
	wire [3:0] T,sout;
	assign T = sin+1;
	assign sout = cb ? T : sin;
	
endmodule