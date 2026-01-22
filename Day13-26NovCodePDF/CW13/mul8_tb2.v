module tb;
	reg [7:0] A;
	reg [7:0] B;
	wire [16:0] Y,Yexp;
	integer i,errcnt;
	
	mul8 dut (Y,A,B);
	
	assign Yexp = A*B;
	
	initial begin
		repeat(1000) begin
			A=$random;
			B=$random;
			#1;
			$display("%0d * %0d = %0d",A,B,Y);
		end
	end
endmodule