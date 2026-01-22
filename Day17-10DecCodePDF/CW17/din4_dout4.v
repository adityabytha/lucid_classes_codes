module din4_dout4(
	input clk,rst,load,
	input [3:0] din,
	output reg [3:0] dout
	);
	
	always@(posedge clk or posedge rst) begin
		if(rst) dout<=0;
		else dout <= load ? din : dout;
	end
endmodule