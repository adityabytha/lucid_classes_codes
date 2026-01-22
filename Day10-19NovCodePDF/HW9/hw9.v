module hw9 (clk,rst,cnt);
	input clk,rst;
	output [6:0] cnt;
	
	parameter UP=0,DOWN=1;
	reg [6:0] cnt;
	reg state;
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
		else cnt <= state ? cnt-1 : cnt+2;
	end
endmodule