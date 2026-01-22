module tb;
	reg signed [3:0] A,B;
	wire signed [4:0] Y;
	
	ss_v2 dut(Y,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,,B,,Y);
		end
	end
endmodule