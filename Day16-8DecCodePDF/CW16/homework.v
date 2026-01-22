module homework(clk,rst,letter,eurikamealy,eurikamoore);
	input clk,rst;
	input [6:0] letter;
	output eurikamealy,eurikamoore;
	
	enum {NO,SH,SO1,SM,SE,SW,SO2,SR,SK} state;
	
	`include "a2z.txt"
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<=NO;
		else
			case(state)
				NO: state <= letter==H ? SH : NO;
				SH: if(letter==O) state <= SO1;
					else state <= letter==H ? SH : NO;
				SO1: case(letter)
					M: state <= SM;
					H: state <= SH;
					default: state <= NO;
					endcase
				SM: case(letter)
					E: state <= SE;
					H: state <= SH;
					default: state <= NO;
					endcase
				SE: case(letter)
					W: state <= SW;
					H: state <= SH;
					default: state <= NO;
					endcase
				SW: case(letter)
					O: state <= SO2;
					H: state <= SH;
					default: state <= NO;
					endcase
				SO2: case(letter)
					R: state <= SR;
					H: state <= SH;
					default: state <= NO;
					endcase
				SR: case(letter)
					K: state <= SK;
					H: state <= SH;
					default: state <= NO;
					endcase
				SK: case(letter)
					H: state <= SH;
					default: state <= NO;
					endcase
				endcase
			end
		assign eurikamealy = (state==SR) && (letter==K);
		assign eurikamoore = (state==SK);
		
endmodule