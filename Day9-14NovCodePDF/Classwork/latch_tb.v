module tb;
	reg a,b;
	wire u,v;
	
	latch dut(u,v,a,b);
	
	initial begin
		a=0;b=1;#10;$display(a,b,,u,v);
		a=1;b=1;#10;$display(a,b,,u,v);//retain
		
		a=1;b=0;#10;$display(a,b,,u,v);
		a=1;b=1;#10;$display(a,b,,u,v);//retain
		
		a=0;b=0;#10;$display(a,b,,u,v);
		a=1;b=1;#10;$display(a,b,,u,v);//cantsay
	end
endmodule