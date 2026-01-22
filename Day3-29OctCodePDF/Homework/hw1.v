//HW1: Draw circuit for half-adder using logic gates and write Verilog code for it
//Also write testbench file and simulate 
module hw1 (cout,sum,a,b);
	input a,b;
	output cout,sum;
	
	xor G1(sum,a,b);
	and G2(cout,a,b);
	
endmodule