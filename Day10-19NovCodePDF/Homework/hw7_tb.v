module tb;
reg [7:0] I; //input
reg [1:0] N; //N ranges from 0 to 7
reg mul,div; //mul=1 then multiply input I by 2^N number of times
wire [9:0] Y;
wire [7:0]Q,R;

	hw7 dut(Q,R,Y,I,N,mul,div);
	
	initial begin
		repeat(10) begin
			I = $random;
			N = $random;
			{mul,div} = $random;
			#1;
			$display(I,,N,,mul,,div,,,Y,,Q,R);
		end
	end
endmodule