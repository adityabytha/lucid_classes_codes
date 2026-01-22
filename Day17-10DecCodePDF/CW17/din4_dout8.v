module din4_dout8 (clk,rst,load,din,dout);
	input clk,rst,load;
	input [3:0] din;
	output reg [7:0] dout;
	
	enum {NO,YES} state;
	
	always @(posedge clk or posedge rst) begin
		if(rst) state<= NO;
		else 
			case(state)
				NO: state <= load ? YES : NO;
				YES: state <= NO;
			endcase
	end
	
	`ifdef V1
		assign load_lsb = (state==NO) && load;
		assign load_msb = (state==YES);
		
		din4_dout4 MSB(clk,rst,load_msb,din,dout[7:4]);
		din4_dout4 LSB(clk,rst,load_lsb,din,dout[3:0]);
	`endif
	
	`ifdef V2
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 0;
			else
				case(state)
					NO: dout <= load ? {dout[7:4],din} : dout;
					YES: dout <= {din,dout[3:0]};
				endcase
		end
	`endif
	
endmodule