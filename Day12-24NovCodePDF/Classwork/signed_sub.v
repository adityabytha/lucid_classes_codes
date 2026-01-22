module signed_sub(Ymag,Ysign,Amag,Asign,Bmag,Bsign);
	input [2:0] Amag,Bmag;
	input Asign,Bsign;
	output [3:0] Ymag;
	output Ysign;
	
	wire [2:0] diff,max,min;
	wire [3:0] sum;
	reg [3:0] Ymag;
	reg Ysign;
	
	assign {max,min} = (Amag>Bmag) ? {Amag,Bmag} : {Bmag,Amag};
	assign diff = max-min;
	assign sum = Amag+Bmag;
	
	always@(Asign,Bsign,diff,sum) begin
		case({Asign,Bsign})
			2'b00,2'b11: Ymag = diff;
			default: Ymag = sum;
		endcase
	end
	
	always@(Asign,Bsign,Amag,Bmag,Ymag) begin
		if(Ymag==0) Ysign=0;
		else
		case(Amag>Bmag)
			1: case({Asign,Bsign})
					2'b00,2'b01: Ysign=0;
					default: Ysign = 1;
				endcase
			0: case({Asign,Bsign})
					2'b11,2'b01: Ysign=0;
					default: Ysign = 1;
				endcase
		endcase
	end
endmodule