module tb;
reg [99:0] I;
wire [6:0] Y;

counting1s  KABALI (I,Y);

initial
	begin
	repeat (10)
		begin
		I={4{$random}};
		#1;
		$display ("I=%b Y=%d",I,Y);
		end
	I={100{1'b1}};
	#1;
		$display ("I=%b Y=%d",I,Y);
	end
	
endmodule