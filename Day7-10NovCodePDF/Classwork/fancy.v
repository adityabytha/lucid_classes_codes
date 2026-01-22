module fancy(clk,rst,cnt);
	input clk,rst;
	output [6:0] cnt;
	
	wire [6:0] b1,b2,b3,tom;
	wire s1,s2;
	reg [6:0] cnt;
	
	assign b1 = cnt +2;
	assign b2 = cnt +1;
	assign s1 = cnt >49;
	assign b3 = s1 ? b2 : b1;
	assign tom = s2 ? 0 : b3;
	assign s2 = cnt==99;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <= 0;
		else cnt <= tom;
	end
endmodule