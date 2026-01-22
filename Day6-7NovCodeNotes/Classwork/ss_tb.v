module tb;
	reg [3:0] Amag,Bmag;
	reg Asign,Bsign;
	wire [4:0] Ymag;
	wire Ysign;
	
	signed_sub dut(Ysign,Ymag,Asign,Amag,Bsign,Bmag);
	
	initial begin
		repeat(10) begin
			Amag = $random;
			Bmag = $random;
			Asign = $random;
			Bsign = $random;
			#1;
			$display("(%s%d) - (%s%d) = (%s%d)",Asign?"-":"+",Amag,Bsign?"-":"+",Bmag,Ysign?"-":"+",Ymag);
			
		end
	end

endmodule