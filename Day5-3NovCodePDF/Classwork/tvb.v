module tb;
	reg [3:0] p;
	
	initial begin
		p = 4'b1010;
		$display("!p = %b",!p);
		$display("~p = %b",~p);
		
	end
endmodule