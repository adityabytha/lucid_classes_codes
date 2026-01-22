module hw10(clk,rst,cnt);
	input clk,rst;
	output [2:0] cnt;
	
	reg [2:0] cnt;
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
				UPM1: cnt <= cnt+1;
				DNM1: cnt <= cnt-1;
				UPM2: cnt <= cnt+1;
				DNM2: cnt <= cnt-1;
				S7:   cnt <= 7;
			endcase
		end
	end
endmodule