module tb;
	reg [99:0] I;
	wire [6:0] Y;
	
	counting100 C100(Y,I);
	
	initial begin
		repeat(10) begin
			I = {4{$random}};
			#1;
			$display("%b -- %0d",I,Y);
		end
		I = {100{1'b1}};
		#1;
		$display("%b -- %0d",I,Y);
	end
endmodule