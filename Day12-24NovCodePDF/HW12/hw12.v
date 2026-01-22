module hw12(clk,rst,day,hrs,min,sec);
	input clk,rst;
	output reg [4:0] day,hrs;
	output reg [5:0] min,sec;
	
	wire [5:0] b1,b2,t1,t2,t3;
	wire [4:0] h1,h2,h3,d1,d2,d3;
	wire s1,s2,s3,s4,s5,s6;
	
	
	assign b1 = sec+1;
	assign s1 = sec==59;
	assign b2 = s1 ? 0 : b1;
	
	always@(posedge clk or posedge rst) begin
		if(rst) sec<=0;
		else sec<=b2;
	end
	
	assign t1=min+1;
	assign s2=min==59;
	assign t2 = s2 ? 0 : t1;
	assign t3 = s1 ? t2 : min;
	
	always@(posedge clk or posedge rst) begin
		if(rst) min <= 0;
		else min <= t3;
	end
	
	assign h1 = hrs+1;
	assign s3 = hrs == 23;
	assign h2 = s3 ? 0 : h1;
	assign s4 = {min,sec}=={6'd59,6'd59};
	assign h3 = s4 ? h2 : hrs;
	
	always@(posedge clk or posedge rst) begin
		if(rst) hrs <=0;
		else hrs<=h3;
	end
	
	assign d1 = day+1;
	assign s5 = day == 30;
	assign d2 = s5 ? 1 : d1;
	assign s6 = {hrs,min,sec}=={5'd23,6'd59,6'd59};
	assign d3 = s6 ? d2 : day;
	
	always@(posedge clk or posedge rst) begin
		if(rst) day <=1;
		else day<=d3;
	end
endmodule
	
	