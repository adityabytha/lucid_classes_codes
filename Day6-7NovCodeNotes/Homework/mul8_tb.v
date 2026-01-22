module tb;
	reg [7:0] A,B;
	wire [16:0] Y;
	
	mul8 dut(Y,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,,B,,,Y);
		end
		/* failed case
		A=13;
		B=141;
		#5;
		$display(A,,B,,,Y);
		$display(tb.dut.c10,tb.dut.p50);
		$display(tb.dut.c5,tb.dut.c3);
		*/
	end
endmodule