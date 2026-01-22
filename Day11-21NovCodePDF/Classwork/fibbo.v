module fibbo (clk,rst,cnt);
	input clk,rst;
	output [3:0] cnt;
	
	reg [3:0] cnt,pcnt;
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=1;
		else cnt<= (cnt==13) ? 1 : (cnt+pcnt);
	end
	always@(posedge clk or posedge rst) begin
		if(rst) pcnt<=0;
		else pcnt <= pcnt==8 ? 0 : cnt;
	end
endmodule