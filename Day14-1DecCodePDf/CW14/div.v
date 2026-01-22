module tb;
	reg [1:0] i,j;
	
	initial begin
		repeat(20) begin
			i=$random;
			j=$random;
			#1;
			$display("i=%d j=%d, q=%d r=%d",i,j,i/j,i%j);
		end
	end
endmodule