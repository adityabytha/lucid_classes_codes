module load_nibble(clk,rst,load,din,dout);
	input clk,rst,load;
	input [3:0] din;
	output [7:0] dout;
	
	reg [7:0] b1,dout; 
	enum {IDLE,LL,LM} state;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state <= IDLE;
		else begin
			case(state)
				IDLE: state <= load ? LL : IDLE;
				LL: state <= LM;
				LM: state <= IDLE;
			endcase
		end
	end
	
	assign b1 = (state==IDLE) ? dout : (state==LL) ? {dout[7:4],din} : {din,dout[3:0]};
	

	always@(posedge clk or posedge rst) begin
		if(rst) dout <= 8'd0;
		else dout <= b1;
	end
endmodule