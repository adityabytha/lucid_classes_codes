module incdeccnt(clk,rst,inc,dec,cnt);
	input clk,rst,inc,dec;
	output [2:0] cnt;
	
	reg [2:0] cnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else
			case({inc,dec})
				2'b00,2'b11: cnt<=cnt;
				2'b10: cnt<= cnt+1;
				2'b01: cnt <= cnt-1;
			endcase
	end
endmodule