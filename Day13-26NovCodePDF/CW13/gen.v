module tb;
	integer i,j;
	integer filename;
	initial begin
		filename=$fopen("gen.txt");
		for( i = 0; i<=7; i=i+1) begin
			for (j=0; j<=7;j=j+1) begin
				$fdisplay(filename,"and G%0d%0d (p%0d%0d,A[%0d],B[%0d]);",i,j,i,j,i,j);
			end
		end
	end
endmodule