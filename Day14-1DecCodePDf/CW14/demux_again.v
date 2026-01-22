module demux(Y,s,i);
	input i,s;
	output reg [1:0] Y;
	
	always @* begin
		Y=0;
		Y[s]=i;
	end
endmodule