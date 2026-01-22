module tb;
	reg a,b;
	wire cout,sum;
	
	hw1 dut(cout,sum,a,b);
	
	initial begin
		a=0;b=0;#1;$display(a,,b,,cout,sum);
		a=0;b=1;#1;$display(a,,b,,cout,sum);
		a=1;b=0;#1;$display(a,,b,,cout,sum);
		a=1;b=1;#1;$display(a,,b,,cout,sum);
	end
endmodule