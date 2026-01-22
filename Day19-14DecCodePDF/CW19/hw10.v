module hw10 (clk,rst,cnt);
	input clk,rst;
	output reg [2:0] cnt;
	
	`ifdef V1
		enum {ODD,EVEN} mountain;
		enum {UP,F7,DOWN} dir;
		
		always @(posedge clk or posedge rst) begin
			if(rst) mountain <= ODD;
			else if (cnt==1 && dir==DOWN)
				case(mountain)
					ODD: mountain <= EVEN;
					EVEN: mountain <= ODD;
				endcase
			else mountain <= mountain;
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) dir <= UP;
			else 
				case(mountain)
					ODD: case(dir)
						UP: dir <= cnt==6 ? DOWN:UP;
						DOWN: dir <= cnt==1 ? UP:DOWN;
					endcase
					EVEN: case(dir)
						UP: dir <= cnt==6 ? F7: UP;
						F7: dir <= DOWN;
						DOWN: dir <= cnt==1 ? UP:DOWN;
					endcase
				endcase
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) cnt<=0;
			else 
				case(mountain)
					ODD: case(dir)
						UP: cnt <= cnt+1;
						DOWN: cnt <= cnt-1;
					endcase
					EVEN: case(dir)
						UP: cnt <= cnt+1;
						F7: cnt <= 7;
						DOWN: cnt <= cnt-1;
					endcase
				endcase
		end
		
	`endif
	
	`ifdef V2
		enum {UPM1,UPM2,DNM1,DNM2,S7} state;
	
		always@(posedge clk or posedge rst) begin
			if(rst) state<= UPM1;
			else begin
				case(state)
					UPM1: state <= (cnt==6) ? DNM1 : UPM1;
					DNM1: state <= (cnt==1) ? UPM2 : DNM1;
					UPM2: state <= (cnt==6) ? S7 : UPM2;
					S7:   state <= DNM2;
					DNM2: state <= (cnt==1) ? UPM1 : DNM2;
				endcase
			end
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) cnt <= 0;
			else begin
				case(state)
					UPM1,UPM2: cnt <= cnt+1;
					DNM1,DNM2: cnt <= cnt-1;
					S7:   cnt <= 7;
				endcase
			end
		end
	`endif
	
endmodule