module signed_sub(Ysign,Ymag,Asign,Amag,Bsign,Bmag);
	input [3:0] Amag,Bmag;
	input Asign,Bsign;
	output [4:0] Ymag;
	output Ysign;
	
	wire [4:0] A1,Ymag;
	wire [3:0] max,min,diff;
	
	//for Ymag
	assign A1 = Amag+Bmag;
	assign {max,min} = (Amag>Bmag) ? {Amag,Bmag} : {Bmag,Amag};
	assign diff = max - min;
	assign s1 = (Asign==Bsign);
	assign Ymag = s1 ? diff : A1;
	
	//for Ysign
	assign s2 = (Amag>Bmag);
	assign Ysign = s2 ? Asign : (~Bsign);
	
endmodule
	