module repeat10_10(clk,rst,hun,tens,units);
	input clk,rst;
	output [3:0] hun,tens,units;
	
	wire [3:0] b1,b2,t1,t2,t3,h1,h2,h3;
	wire s1,s2,s3,s4;
	reg [3:0] units,tens,hun;
	
	assign b1 = units+1;
	assign s1 = units==9;
	assign b2 = s1 ? 0 : b1;
	
	always@(posedge clk or posedge rst) begin
		if(rst) units<=0;
		else units<=b2;
	end
	
	assign t1=tens+1;
	assign s2=tens==9;
	assign t2 = s2 ? 0 : t1;
	assign t3 = s1 ? t2 : tens;
	
	always@(posedge clk or posedge rst) begin
		if(rst) tens <= 0;
		else tens <= t3;
	end
	
	assign h1 = hun+1;
	assign s3 = hun == 9;
	assign h2 = s3 ? 0 : h1;
	assign s4 = {tens,units}=={4'd9,4'd9};
	assign h3 = s4 ? h2 : hun;
	
	always@(posedge clk or posedge rst) begin
		if(rst) hun <=0;
		else hun<=h3;
	end
endmodule
	
	