module hw7 (Q,R,Y,I,N,mul,div);
input [7:0] I; //input
input [1:0] N; //N ranges from 0 to 7
input mul,div; //mul=1 then multiply input I by 2^N number of times
output [9:0] Y;
output [7:0]Q,R;

	wire [9:0] Y;
	wire [7:0] Q,R;
	assign Y = mul ? I*(2**N) : 0;
	assign Q = div ? I/(2**N) : 0;
	assign R = div ? I%(2**N) : 0;
	

endmodule
