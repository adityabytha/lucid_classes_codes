module octal_ha(cout,sum,A,B);
	input [2:0] A,B;
	output [2:0] sum;
	output cout;
	
	wire [3:0] decsum;
	
	assign decsum = A+B;
	
	assign cout = decsum[3];
	assign sum = decsum[2:0];
	
endmodule