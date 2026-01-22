module tb;
	reg [2:0] r;
	reg [1:0] k;
	
	parameter [2:0] M=5;
	parameter [1:0] N=3;
	
	initial begin
		r=5;
		k=3;
		if({r,k}=={M,N}) $display("TRUE");
		else $display("FALSE");
		
	end
endmodule