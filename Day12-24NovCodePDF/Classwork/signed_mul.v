module signed_mul(Ymag,Ysign,Amag,Asign,Bmag,Bsign);
	input [2:0] Amag,Bmag;
	input Asign,Bsign;
	output [5:0] Ymag;
	output Ysign;
	
	
	wire [5:0] Ymag;
	assign Ymag=Amag*Bmag;
	
	`ifdef M1
		reg Ysign;
		always@(Asign,Bsign) begin
			case({Asign,Bsign})
				2'b00,2'b11: Ysign=0;
				default: Ysign=1;
			endcase
		end
	`endif
	
	`ifdef M2
		wire Ysign;
		assign Ysign = Asign ^ Bsign;
	`endif
	
	`ifdef M3
		wire Ysign;
		`ifdef M31
			assign Ysign = (Asign==Bsign) ? 0 : 1;
		`endif
		
		`ifdef M32
			assign Ysign = !(Asign==Bsign);
		`endif
		
		`ifdef M33
			assign Ysign = (Asign!=Bsign);
		`endif
	`endif
	
endmodule