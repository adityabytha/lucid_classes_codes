module mod5 (clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	wire [2:0] cnt;
	wire d1,d2,d0;
	reg q2,q1,q0;
	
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
	
	and G1(d2,q1,q0);
	xor G2(d1,q1,q0);
	nor G3(d0,q2,q0);
	
endmodule
	