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
			if(Asign==0)
				$write("+");
			else
				$write("-");
			$write(Amag);
			$write("(-)");
			if(Bsign==0)
				$write("+");
			else
				$write("-");
			$write(Bmag);
			$write("=");
			if(Ysign==0)
				$write("+");
			else
				$write("-");
			$write(Ymag);
			$display();
		end
	end

endmodule