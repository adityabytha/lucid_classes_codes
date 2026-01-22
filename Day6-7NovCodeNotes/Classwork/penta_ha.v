module penta_ha(cout,sum,A,B);
	input [2:0] A,B;
	output [2:0] sum;
	output cout;
	
	wire [3:0] decsum;
	wire [2:0] sum,diff;
	wire cout;
	
	assign decsum = A+B;
	assign cout = decsum>4;
	assign diff = decsum - 3'd5;
	assign sum = cout ? diff : decsum;
	
endmodule