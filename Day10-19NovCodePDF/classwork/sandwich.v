module sandwich(clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	`ifdef DFLOW
		parameter mod4=0;
		parameter mod6=1;
		reg state;
		wire s1,s2,s3,s4,state_in;
		wire [2:0] b1,b2,b3,b4,cnt_in;
		reg [2:0] cnt;
		
		
		assign s1 = s3 ? mod6 : mod4;
		assign s3 = cnt ==3;
		
		assign s4= cnt==5;
		assign s2 = s4 ? mod4 : mod6;
		
		assign state_in = state ? s2 : s1;
		
		always@(posedge clk or posedge rst) begin
			if(rst) state <= mod4;
			else state <= state_in;
		end
		
		assign b1 = cnt+1;
		assign b4 = cnt+1;
		assign b2 = s3 ? 0 : b1;
		assign b3 = s4 ? 0 : b4;
		
		assign cnt_in = state ? b3 : b2;
		
		always@(posedge clk or posedge rst) begin
			if(rst) cnt <= 0;
			else cnt <= cnt_in;
		end
		
	`endif
	
	`ifdef BEH
		parameter mod4=0;
		parameter mod6=1;
		reg state;
		reg [2:0] cnt;

		always@(posedge clk or posedge rst) begin
			if(rst) state<=mod4;
			else begin
				if(state==mod6) state <= (cnt==5) ? mod4 : mod6;
				else state <= (cnt==3) ? mod6 : mod4;
			end
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) cnt <= 0;
			else begin
				case(state)
					mod6: cnt<= (cnt==5) ? 0 : (cnt+1);
					mod4: cnt<= (cnt==3) ? 0 : (cnt+1);
				endcase
			end
		end
		
	`endif
endmodule