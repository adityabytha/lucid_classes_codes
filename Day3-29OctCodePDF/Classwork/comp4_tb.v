module tb;
	reg a3,a2,a1,a0,b3,b2,b1,b0;
	wire gt,eq,lt;
	
	comp4 dut(gt,eq,lt,a3,a2,a1,a0,b3,b2,b1,b0);
	
	initial begin
		repeat(20) begin
			{a3,a2,a1,a0,b3,b2,b1,b0} = $random;
			#1;
			$display({a3,a2,a1,a0},,{b3,b2,b1,b0},,gt,eq,lt);
		end
	end
endmodule