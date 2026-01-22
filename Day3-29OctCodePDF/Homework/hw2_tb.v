module tb;
	reg [7:0] A,B;
	wire gt,eq,lt;
	
	hw2 dut(gt,eq,lt,A,B);
	
	initial begin
		repeat(10) begin
			A=$random;
			B=$random;
			#1;
			$display(A,,B,,gt,eq,lt);
		end
		//equal case
		A=8'd150;B=8'd150; #1; $display(A,,B,,gt,eq,lt);
		A=8'd0;B=8'd0; #1; $display(A,,B,,gt,eq,lt);
	end
endmodule