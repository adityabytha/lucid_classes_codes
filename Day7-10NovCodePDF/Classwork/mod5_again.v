module mod5_again(clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	wire [2:0] cnt;
	wire d2,d1,d0;
	reg q2,q1,q0;
	
	wire [2:0] b1;
	wire s1;
	
	assign cnt = {q2,q1,q0};
	always@(posedge clk or posedge rst) begin
		if(rst) q2<=0;
		else q2<=d2;
	end
	always@(posedge clk or posedge rst) begin
		if(rst) q1<=0;
		else q1<=d1;
	end
	always@(posedge clk or posedge rst) begin
		if(rst) q0<=0;
		else q0<=d0;
	end
	
	assign b1 = cnt +1;
	assign s1 = cnt==4;
	assign {d2,d1,d0} = s1 ? 0 : b1;
	
endmodule