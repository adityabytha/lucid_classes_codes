module tb;
	reg [3:0] A,B;
	wire [8:0] Y;
	
	mul4 dut(Y,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,"*",B,"=",Y);
		end
	end
endmodule