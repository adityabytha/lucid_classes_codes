module tb;
	reg a,b;
	wire gt,eq,lt;

	comp1 dut(gt,eq,lt,a,b);

	initial begin
		a=0;b=0;#1;$display(a,b,,gt,eq,lt);
		a=0;b=1;#1;$display(a,b,,gt,eq,lt);
		a=1;b=0;#1;$display(a,b,,gt,eq,lt);
		a=1;b=1;#1;$display(a,b,,gt,eq,lt);
		
	end
endmodule