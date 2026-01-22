module tb;
	reg [7:0] A,B;
	wire gt,eq,lt;
	
	comp8 dut(gt,eq,lt,A,B);
	
	initial begin
		repeat(20) begin
			A=$random;
			B=$random;
			#1;
			$display(A,,B,,gt,eq,lt);
		end
	end
endmodule