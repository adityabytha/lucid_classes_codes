module tb;
	reg [7:0] I;
	reg [1:0] N;
	reg mul,div;
	wire [10:0] Y;
	wire [7:0] Q,R;
	
	hw7 dut (Q,R,Y,I,N,mul,div);
	
	initial begin
		repeat(10) begin
			I=$random;
			N=$random;
			mul=$random;
			div=$random;
			#1;
			$display("------------");
			$display("mul,div = %b%b",mul,div);
			$display("I=%0d",I);
			$display("N=%0d",N);
			$display("Y=%0d Q=%0d R=%0d",Y,Q,R);
		end
	end
endmodule