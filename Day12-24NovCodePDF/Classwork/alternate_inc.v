module alternate_inc(clk,rst,inc,cnt);
	input clk,rst,inc;
	output [2:0] cnt;
	
	reg [2:0] cnt;
	`ifdef VERILOG
		parameter ODD=0,EVEN=1;
		reg state;
	`endif
	`ifdef SV
		enum {ODD,EVEN} state;
	`endif
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<= ODD;
		else begin
			case(state)
				ODD: state<= inc ? EVEN : ODD;
				EVEN: state<= inc ? ODD : EVEN;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else begin	
			case(state)
				ODD: cnt<= inc ? cnt+1 : cnt;
				EVEN: cnt<=cnt;
			endcase
		end
	end

endmodule