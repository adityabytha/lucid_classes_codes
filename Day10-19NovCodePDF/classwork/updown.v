module updown(clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	parameter DOWN=1;
	parameter UP=0;
	reg state;
	reg [2:0] cnt;
		
	always@(posedge clk or posedge rst) begin
		if(rst) state<=UP;
		else begin
			case(state)
				DOWN: state<= (cnt==1) ? UP : DOWN;
				UP: state<= (cnt==6) ? DOWN : UP;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else begin
			if(cnt==7) cnt<=6;
			else begin
				if(cnt==0) cnt<=1;
				else begin
					cnt<= state ? cnt-1 : cnt+1;
				end
			end
		end
	end
endmodule
				