module updown_v3 (clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	enum {UP,DOWN,F7,S7} state;
	reg [2:0] cnt;
	
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<= UP;
		else begin	
			case(state)	
				UP: state<= (cnt==6) ? F7 : UP;
				DOWN: state <= cnt==1 ? UP : DOWN;
				F7: state <= S7;
				S7: state <= DOWN;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<= 0;
		else begin
			if(cnt==0) cnt<=1;
			else begin
				case(state) 
					UP: cnt<=cnt+1;
					DOWN: cnt<=cnt-1;
					F7: cnt <= 7;
					S7: cnt<=6;
				endcase
			end
		end
	end
endmodule