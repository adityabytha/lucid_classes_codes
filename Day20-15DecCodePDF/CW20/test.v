module tb;

	sub S1();
	sub #(.N(2)) S2();
	sub #(.N(12)) S3();
	
endmodule

module sub();
	parameter N=5;
	initial begin
		$display("%m",N);
	end
endmodule