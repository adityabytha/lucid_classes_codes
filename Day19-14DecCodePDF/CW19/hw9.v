module hw9 (clk,rst,cnt);
	input clk,rst;
	output [6:0] cnt;
	
	enum {UP,DOWN} state;
	reg [6:0] cnt;
	always@(posedge clk or posedge rst) begin
		if(rst) state <= UP;
		else begin
			case(state)
				UP: state <= (cnt==98) ? DOWN : UP;
				DOWN: state <= (cnt==1) ? UP : DOWN;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <= 0;
		else 
			case(state)
				UP: cnt <= cnt+2;
				DOWN: cnt <= cnt-1;
			endcase
	end
endmodule