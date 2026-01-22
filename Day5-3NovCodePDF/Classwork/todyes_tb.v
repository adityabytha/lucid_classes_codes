module tb;
	reg [4:0] tod;
	wire [4:0] yes;
	
	todyes dut(yes,tod);
	
	initial begin
		repeat(10) begin
			tod = $urandom_range(2,30);
			#1;
			$display(tod,,yes);
		end
		tod = 5'd1;
		#1;
		$display(tod,,yes);
	end
endmodule	