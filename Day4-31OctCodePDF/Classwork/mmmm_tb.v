module tb;
reg [7:0] A,B,C,D;
wire [7:0] max,midH,midL,min;

mmmm MMMM(max,midH,midL,min,A,B,C,D);

initial
	begin
	repeat (10)
		begin
		A=$random;
		B=$random;
		C=$random;
		D=$random;
		#1;
		$display (A,,B,,C,,D,"---",,max,,midH,,midL,,min);
		end
	end
	
endmodule