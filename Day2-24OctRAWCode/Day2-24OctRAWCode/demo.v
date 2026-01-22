module tb;

initial
	begin
	$display (0);
	$display ("%b",0);//00000000000000000000000000000000
	$display ("%b",1'b0);
	$display ("%b",2'b00);
	$display ("%b",3'b000);
	end
	
endmodule
