module hw15(
	input clk,rst,
	input [6:0] letter,
	output eurika_mealy,eurika_moore
	);
	//A D I T Y A
	enum {NO,SA1,SD,SI,ST,SY,SA2} state;
	
	`include "a2z.txt"
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<=NO;
		else
			case(state)
				NO: state <= letter==A ? SA1 : NO;
				SA1: case(letter)
					D: state <= SD;
					A: state <= SA1;
					default: state <= NO;
					endcase
				SD: case(letter)
					I: state <= SI;
					A: state <= SA1;
					default: state <= NO;
					endcase
				SI: case(letter)
					T: state <= ST;
					A: state <= SA1;
					default: state <= NO;
					endcase
				ST: case(letter)
					Y: state <= SY;
					A: state <= SA1;
					default: state <= NO;
					endcase
				SY: case(letter)
					A: state <= SA2;
					default: state <= NO;
					endcase
				SA2: case(letter)
					A: state <= SA1;
					D: state <= SD;
					default: state <= NO;
					endcase
			endcase
	end
	
	assign eurika_mealy = (state==SY) && (letter==A);
	assign eurika_moore = (state==SA2);
	
endmodule