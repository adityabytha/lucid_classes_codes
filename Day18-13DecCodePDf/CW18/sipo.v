module sipo(clk,rst,start,din,dout);
	input clk,rst,start;
	input din;
	output reg [7:0] dout;
	wire [3:0] cnt;
	
	mahesh2 pokiri(clk,rst,start,done,cnt);
	
	`ifdef V1
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 8'bxxxx_xxxx;
			else
				case(cnt)
					8: dout <= dout;
					7: dout <= {din,dout[6:0]};
					6: dout <= {dout[7],din,dout[5:0]};
					5: dout <= {dout[7:6],din,dout[4:0]};
					4: dout <= {dout[7:5],din,dout[3:0]};
					3: dout <= {dout[7:4],din,dout[2:0]};
					2: dout <= {dout[7:3],din,dout[1:0]};
					1: dout <= {dout[7:2],din,dout[0]};
					0: dout <= {dout[7:1],din};
				endcase
		end
	`endif
	
	`ifdef V2
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 8'bxxxx_xxxx;
			else if(cnt==8) dout <= dout;
			else dout[cnt] <= din;
		end
	`endif
	
	`ifdef V3
		reg [7:0] dout_internal;
		always@(posedge clk or posedge rst) begin
			if(rst) dout_internal <= 8'bxxxx_xxxx;
			else if (cnt==8) dout_internal <= dout_internal;
			else dout_internal[cnt] <= din;
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 8'bxxxx_xxxx;
			else
				if(cnt==0) dout <= {dout_internal[7:1],din};
		end
	`endif
	
endmodule