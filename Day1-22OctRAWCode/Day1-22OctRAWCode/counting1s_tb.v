module tb;
reg [7:0] I;
wire [3:0] Y;

counting1s  KABALI (I,Y);

initial
	begin
	repeat (10)
		begin
		I=$random;
		#1;
		$display ("I=%b Y=%d",I,Y);
		end
	I=8'b11111111;
	#1;
		$display ("I=%b Y=%d",I,Y);
	end
	
endmodule