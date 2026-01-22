module mahesh2 ( clk,rst,start,done,cnt);
	input clk,rst,start;
	output done;
	output reg [3:0] cnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <= 8;
		else
			if(cnt==8) cnt<= start ? 7 : 8;
			else		cnt <= cnt==0 ? 8 : cnt-1;
		
	end

	assign done = cnt==0;
	
endmodule