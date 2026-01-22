module hw4 (clk,rst,cnt);
	input clk,rst;
	output [6:0] cnt;
	
	wire s1;
	wire [6:0] b1,b2;
	reg [6:0] cnt;
	
	assign s1 = (cnt==0);
	assign b1 = cnt-1;
	assign b2 = s1 ? 99 : b1;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <= 99;
		else cnt <= b2;		
	end
	
endmodule

//starts on rst with 99
//decrements by 1
//ends 0 and starts at 99