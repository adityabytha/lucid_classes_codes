module tb;
	reg [3:0] A,B;
	wire [7:0] Y;
	
	mul4 dut(Y,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,B,,Y);
			//$display(tb.dut.p00);
			//$stop;
		end
		A=15;
		B=15;
		#1;
		$display(A,B,,Y);
	end
endmodule