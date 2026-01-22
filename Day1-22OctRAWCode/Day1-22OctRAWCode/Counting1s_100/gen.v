module tb;

integer i;

initial
	begin
	for (i=99;i>=0;i=i-1)
	
		$display ("wire [6:0]S%0d;",i);
	for (i=99;i>=0;i=i-1)
		$display ("obp G%0d (S%0d,I[%0d],S%0d);",i,i+1,i,i);
	end
	
endmodule