module hw5(clk,rst,cnt);
	input clk,rst;
	output [5:0] cnt;
	reg [5:0] cnt,icnt;
	
	always@(posedge clk or posedge rst) begin
		if(rst) icnt<= 1;
		else
			`ifdef IFELSE
				begin
				if(icnt==11) icnt<=1;
				else icnt<=icnt+1;
				end
			`elsif CASE
				begin
					case(icnt)
						11: icnt<=1;
						default: icnt<=icnt+1;
					endcase
				end
			`else
				begin
					icnt <= icnt==11 ? 1 : (icnt+1);
				end
			`endif
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) cnt <=0;
		else cnt<= cnt==55 ? 0:(cnt+icnt);
	end
endmodule