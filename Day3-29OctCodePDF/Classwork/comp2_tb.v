module tb;
	reg a1,a0,b1,b0;
	wire gt,eq,lt;
	
	comp2 dut(gt,eq,lt,a1,a0,b1,b0);
	
	initial begin
		repeat(10) begin
			{a1,a0,b1,b0} = $random;
			#1;
			$display({a1,a0},,{b1,b0},,gt,eq,lt);
		end
	end

endmodule