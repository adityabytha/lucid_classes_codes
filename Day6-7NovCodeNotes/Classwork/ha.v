module ha(cout,sum,a,b);
	input a,b;
	output cout,sum;
	`ifdef STRUCTURAL
	xor G1(sum,a,b);
	and G2(cout,a,b);
	`endif
	
	`ifdef TRANSISTOR
		myxor G1(sum,a,b);
		myand G2(cout,a,b);
	`endif

endmodule