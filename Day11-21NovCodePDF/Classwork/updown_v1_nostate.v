module updown_v1_nostate(clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	reg [2:0] cnt;
	reg [2:0] pcnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) pcnt<=5;
		else pcnt <= cnt;
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else if(cnt==7) cnt<=6;
		else begin
			if(cnt==0) cnt<=1;
			else cnt <= pcnt<cnt ? (cnt+1) : (cnt-1);
		end
	end
endmodule