module hw5(clk,rst,cnt);
	input clk,rst;
	output [5:0] cnt;
	
	wire [3:0] b1,b2;
	wire s1,s2;
	wire [5:0] b3,b4;
	reg [3:0] icnt;
	reg [5:0] cnt;
	
	assign b1 = icnt+1;
	assign s1 = icnt==10;
	assign b2 = s1 ? 0 : b1;
	
	always@(posedge clk or posedge rst) begin
		if(rst) icnt <= 0;
		else icnt <= b2;
	end
	
	assign b3 = b2+cnt;
	assign s2 = cnt==55;
	assign b4 = s2 ? 0 : b3;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<= 0;
		else cnt <= b4;
	end
	
endmodule
	