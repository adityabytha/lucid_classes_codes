module tb;
	wire y;
	not G1(y,1'b0);
	not G2(y,1'b1);
	
	initial begin
		#1; 
		$display(y);
	end
endmodule