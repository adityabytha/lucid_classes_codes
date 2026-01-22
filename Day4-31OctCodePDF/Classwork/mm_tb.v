module tb;
	reg [7:0] A,B;
	wire [7:0] max,min;
	
	mm dut(max,min,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,,B,"---",max,,min);
		end
	end
endmodule