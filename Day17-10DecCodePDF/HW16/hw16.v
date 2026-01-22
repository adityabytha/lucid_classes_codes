module hw16 (
input clk,rst,load,
input[3:0] din,
output reg [15:0] dout
);

	enum {NO,N2,N3,N4} state;
	
	always@(posedge clk or posedge rst) begin
		if(rst) state<= NO;
		else
			case(state)
				NO: state <= load ? N2 : NO;
				N2: state <= N3;
				N3: state <= N4;
				N4: state <= NO;
			endcase
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) dout <= 0;
		else 
			case(state)
				NO: dout <= load ? {dout[15:4],din} : dout;
				N2: dout <= {dout[15:8],din,dout[3:0]};
				N3: dout <= {dout[15:12],din,dout[7:0]};
				N4: dout <= {din,dout[11:0]};
			endcase
	end
	
//000000 1   ?   ?     ?   0000
//      3:0 7:4 11:8 15:12  dout retains its old value


endmodule