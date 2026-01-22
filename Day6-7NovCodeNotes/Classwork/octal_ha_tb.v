module tb;
	reg [2:0] A,B;
	wire [2:0] sum;
	wire cout;
	
	octal_ha dut(cout,sum,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,"+",B,"=",cout,sum);
		end
	end
endmodule