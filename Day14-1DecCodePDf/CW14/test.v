module tb;
	reg [7:0] N;
	initial begin
		N=123;
		$display(N,,N,,N,0);
		$display(N[7:1],,N>>1,,N/2,,N[0]);
		$display(N[7:2],,N>>2,,N/4,,N[1:0]);
		$display(N[7:3],,N>>3,,N/8,,N[2:0]);
	end
endmodule