module tb;
reg [7:0] A,B,C;
wire [7:0] max,mid,min;

max_mid_min MMM (max,mid,min,A,B,C);

initial
	begin
	repeat (10)
		begin
		A=$random;
		B=$random;
		C=$random;
		#1;
		$display (A,,B,,C,,"---",,max,,mid,,min);
		end
	end
	
endmodule