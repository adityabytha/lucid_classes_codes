module hw8 (clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	parameter mod4=0,mod6=1,mod2=2;
	reg [1:0] state;
	reg [2:0] cnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<=mod4;
		else begin
			case(state)
				mod4: state<= (cnt==3) ? mod6 : mod4;
				mod6: state <= (cnt==5) ? mod2 : mod6;
				mod2: state <= (cnt==1) ? mod4 : mod2;
			endcase
		end
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt<=0;
		else begin
			case(state)
				mod4: cnt <= (cnt==3) ? 0 : cnt+1;
				mod6: cnt <= (cnt==5) ? 0 : cnt+1;
				//mod2: cnt <= (cnt==1) ? 0 : cnt+1;
				mod2: cnt <= !(cnt==1);
			endcase
		end
	end
endmodule