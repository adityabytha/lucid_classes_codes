//HW17 : PISO with baud rate 2
// 7766554433221100
module hw17 (clk,rst,start,din,dout);
	input clk,rst,start;
	input [7:0] din;
	output dout;
	
	reg [3:0] cnt;
	enum {IDL,S1,S2} state;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state <= IDL;
		else 
			case(state)
				IDL: state <= start ? S1 : IDL;
				S1: state <= S2;
				S2: state <= (cnt==0) ? IDL : S1;
			endcase
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <= 8;
		else
			case(state)
				IDL: cnt <= start ? 7 : 8;
				S1: cnt <= cnt;
				S2: cnt <= cnt-1;
			endcase
	end
	
	wire dout;
	assign dout = (cnt==8) ? 1'bx : din[cnt];
	
endmodule