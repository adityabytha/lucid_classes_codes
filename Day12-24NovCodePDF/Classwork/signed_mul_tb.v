module tb;
	reg [2:0] Amag,Bmag;
	reg Asign,Bsign;
	wire [5:0] Ymag;
	wire Ysign;
	
	signed_mul dut(Ymag,Ysign,Amag,Asign,Bmag,Bsign);
	
	initial begin
		repeat(10) begin
			Amag=$random;
			Bmag=$random;
			{Asign,Bsign}=$random;
			#1;
			$display("%s%d x %s%d = %s%d",
					Asign?"-":"+",Amag,
					Bsign?"-":"+",Bmag,
					Ysign?"-":"+",Ymag			
					);
		end
	end
	
endmodule