module mm(max,min,A,B);
	input [7:0] A,B;
	output [7:0] max,min;
	
	//wire [7:0] T1;
	wire gt;
	assign gt = A>B;
	assign {max,min} = gt ? {A,B} : {B,A};
	
endmodule