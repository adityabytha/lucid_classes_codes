module repeat5_012(clk,rst,cnt);
	input clk,rst;
	output [1:0] cnt;
	
	wire [2:0] b1,b2;
	wire s1,s2;
	wire [1:0] b3,b4,b5;
	reg [2:0] icnt;
	reg [1:0] cnt;
	
	assign b1 = icnt+1;
	assign s1 = icnt==5;
	assign b2 = s1 ? 3'd1 : b1;
	
	always@(posedge clk or posedge rst) begin
		if(rst) icnt <= 1;
		else icnt<=b2;
	end
	
	assign b3 = cnt +1;
	assign s2 = cnt==2;
	assign b4 = s2 ? 0 : b3;
	assign b5 = s1 ? b4 : cnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else cnt<=b5;
	end
endmodule