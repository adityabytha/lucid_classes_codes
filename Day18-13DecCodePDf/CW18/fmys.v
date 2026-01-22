module fmys(y1,y0,f,m,y,s);
	input f,m,y,s;
	output y1,y0;
	
	reg y1,y0;
	
	`ifdef V2
		always@(f,m,y,s) begin
			casex({f,m,y,s})
				4'b1xxx: {y1,y0} = 2'b11;
				4'b01xx: {y1,y0} = 2'b10;
				4'b001x: {y1,y0} = 2'b01;
				4'b0001: {y1,y0} = 2'b00;
				4'b0000: {y1,y0} = 2'b11;
			endcase
		end
	`endif
	
	`ifdef V3
		always@(f,m,y,s) begin
			case(1)
				f: {y1,y0} = 2'b11;
				m: {y1,y0} = 2'b10;
				y: {y1,y0} = 2'b01;
				s: {y1,y0} = 2'b00;
				default: {y1,y0} = 2'b11;
			endcase
		end
	`endif
	
endmodule