module hw13(clk,rst,day,hrs,min,sec);
	input clk,rst;
	output reg [4:0] day,hrs;
	output reg [5:0] min,sec;
	
	wire [5:0] b1,b2,t1,t2,t3;
	wire [4:0] h1,h2,h3,d1,d2,d3,d4,d5,d6;
	wire s1,s2,s3,s4,s5,s6,s7,k1,k2,k3,k4,k5;
	
	//enum {M1,M2} state;
	parameter M1 = 0;
	parameter M2 = 1;
	reg state;
	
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
	assign s6 = day == 31;
	assign s7 = {hrs,min,sec}=={5'd23,6'd59,6'd59};
	assign d2 = s5 ? 1 : d1;
	assign d3 = s6 ? 1 : d1;
	assign d4 = s7 ? d2 : day;
	assign d5 = s7 ? d3 : day;
	assign d6 = state ? d5 : d4;
	
	always@(posedge clk or posedge rst) begin
		if(rst) day <=1;
		else day<=d6;
	end
	
	assign k1 = {day,hrs,min,sec}=={5'd30,5'd23,6'd59,6'd59};
	assign k2 = {day,hrs,min,sec}=={5'd31,5'd23,6'd59,6'd59};
	assign k3 = k1 ? M2 : M1;
	assign k4 = k2 ? M1 : M2;
	assign k5 = state ? k4 : k3;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state <= M1;
		else state <= k5;
	end
		
endmodule
	
	