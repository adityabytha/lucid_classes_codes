module demux(Y,S,i);
	input i;
	input [7:0] S;
	output reg [255:0] Y;
	
	always @* begin
		Y=0;
		Y[S] = i;
	end
endmodule