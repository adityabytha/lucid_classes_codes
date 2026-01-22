module tb;
	reg [7:0] A,B,C,D,E;
	wire [7:0] max,midH,mid,midL,min;
	
	mmmmm MMMMM(max,midH,mid,midL,min,A,B,C,D,E);
initial
	begin
	repeat (10)
		begin
		A=$random;
		B=$random;
		C=$random;
		D=$random;
		E=$random;
		#1;
		$display (A,,B,,C,,D,E,"---",,max,,midH,,mid,,midL,,min);
		end
	end
	
endmodule