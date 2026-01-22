module piso (clk,rst,start,din,dout);
	input clk,rst,start;
	input [7:0] din;
	output dout;
	
	wire [3:0] cnt;
	
	mahesh2 pokiri(clk,rst,start,done,cnt);
	
	`ifdef V1
		reg dout;
		always@(din or cnt) begin
			case(cnt)
				8: dout = 1'bx;
				7: dout = din[7];
				6: dout = din[6];
				5: dout = din[5];
				4: dout = din[4];
				3: dout = din[3];
				2: dout = din[2];
				1: dout = din[1];
				0: dout = din[0];
				default: dout = 1'bx;
			endcase
		end
	`endif
	`ifdef V2
		wire dout;
		assign dout = (cnt==8) ? 1'bx : din[cnt] ;
	`endif
endmodule