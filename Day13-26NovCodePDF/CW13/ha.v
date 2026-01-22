module ha (cout,sum,a,b);
	output cout,sum;
	input a,b;
	`ifdef STRUCT
		wire cout,sum;
		xor G1(sum,a,b);
		and G1(cout,a,b);
	`endif
	`ifdef DFLOW
		wire cout,sum;
		assign {cout,sum} = a+b;
	`endif
	
	`ifdef BEH
		reg cout,sum;
		always@(a,b) {cout,sum} = a+b;
	`endif
	
endmodule