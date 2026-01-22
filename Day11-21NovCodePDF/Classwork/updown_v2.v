module updown_v2 (clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	`ifdef VERILOG
	parameter UP=0,DOWN=1,F4=2,S4=3;
	reg [1:0] state;
	`endif
	`ifdef SV
	enum {UP,DOWN,F4,S4} state;
	`endif
	reg[2:0] cnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<= UP;
		else begin
			case(state)
				UP: state<= (cnt==6) ? DOWN : UP;
				DOWN: if(cnt==5) state <= F4;
						else state<= (cnt==1) ? UP : DOWN;
				F4: state <= S4;
				S4: state <= DOWN;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else begin
			if(cnt==7) cnt <= 6;
			else begin
				if(cnt==0) cnt <= 1;
				else begin
					case(state)
						UP: cnt<= cnt+1;
						DOWN: cnt <= cnt-1;
						F4: cnt <= 4;
						S4: cnt <= 3;
					endcase
				end
			end
		end
	end
endmodule