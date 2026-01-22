module tb;
	reg [2:0] A,B;
	wire [2:0] sum;
	wire cout;
	
	penta_ha dut(cout,sum,A,B);
	
	initial begin
		repeat(10) begin
			A=$urandom_range(0,4);
			B=$urandom_range(0,4);
			#1;
			$display(A,"+",B,"=",cout,sum);
		end
	end
endmodule