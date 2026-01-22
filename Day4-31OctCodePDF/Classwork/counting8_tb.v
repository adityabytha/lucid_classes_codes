module tb;
	reg [7:0] I;
	wire [3:0] Y;
	
	counting8 C8(Y,I);
	
	initial begin
		repeat(10) begin
			I = $random;
			#1;
			$display("%8b -- %0d",I,Y);
		end
		//all 1s
		I =8'b11111111;
		#1; $display("%8b -- %0d",I,Y);
	end
endmodule