module tb;
	reg [1:0] A,B;
	initial begin
		A=2'b00;B=2'b00; $display(A,,B,,A==B);
		A=2'b00;B=2'b10; $display(A,,B,,A!=B);
		
		A=2'bx0;B=2'b00; $display(A,,B,,A==B);
		A=2'b00;B=2'bz0; $display(A,,B,,A!=B);//T
		
		A=2'bx0;B=2'b00; $display(A,,B,,A===B);//F
		A=2'b00;B=2'bz0; $display(A,,B,,A!==B);//T
		
	end
endmodule	