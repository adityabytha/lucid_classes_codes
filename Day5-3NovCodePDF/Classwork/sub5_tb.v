module tb;
	reg [4:0] A,B;
	wire [4:0] diff;
	
	sub5 dut(diff,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$urandom_range(0,A);
			#1;
			$display(A,,B,,diff);
		end
	end
endmodule