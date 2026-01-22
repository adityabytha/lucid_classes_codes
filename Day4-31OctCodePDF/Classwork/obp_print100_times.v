module tb;
	integer i;
	initial begin
		
		for(i=99;i>0;i=i-1) begin
			//$display("obp100 BIT%0d(S%0d,I[%0d],S%0d);",i,i,i,i+1);
			$display("wire [6:0] S%0d;",i);
		end
		
	end
endmodule