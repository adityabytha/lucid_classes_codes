module demux(y1,y0,i,s);
	input i,s;
	output reg y1,y0;
	
	always @* begin
		`ifdef LATCH
			case(s)
				0: y0=i;
				1: y1=i;
			endcase
		`endif
		`ifdef POPULAR
			y1=0;
			y0=0;
			case(s)
				0: y0=i;
				1: y1=i;
			endcase
		`endif
		`ifdef ATLEAST
			case(s)
				0: begin y0=i; y1=0; end
				1: begin y1=i; y0=0; end
			endcase
		`endif
	end
endmodule