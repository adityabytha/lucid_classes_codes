module tb;
	reg eye,s;
	wire [1:0] why;
	
	demux dut (
				.s(s),
				.i(eye),
				.Y(why)
				);
				
	initial begin
		repeat(20) begin
			eye=$random;
			s=$random;
			#1;
			$display("s=%b, eye=%b,Y=%b",s,eye,why);
		end
	end
endmodule