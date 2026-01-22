module tb;
	integer i;
	integer fp;
	
	initial begin
		fp = $fopen("a2z.txt");
		for (i=65; i<=90; i=i+1)
			$fdisplay(fp,"parameter %s=%0d;",i,i);
	end
endmodule