module tb;
	reg [3:0] r;
	
	initial begin
		r=6;
		$display("%d %b",r,r);
		$display("%d %b",!r,!r);
		$display("%d %b",~r,~r);
		
	end
endmodule