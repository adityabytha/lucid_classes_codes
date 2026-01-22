module mahesh(clk,rst,rajesh,ujwal);
	input clk,rst,rajesh;
	output ujwal;
	
	reg [2:0] anu;
	
	always@(posedge clk or posedge rst) begin
		if(rst) anu <= 0;
		else
			if(anu==0) anu <= rajesh ? 1 : 0;
			else		anu <= anu==6 ? 0 : (anu+1);
	end
	
	assign ujwal = (anu==6);
	
endmodule