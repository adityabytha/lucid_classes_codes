module hw12 (
	input clk,rst,
	output reg [4:0] day,hrs,
	output reg [5:0] min,sec
	);
	
	always @(posedge clk or negedge rst) begin
		if(!rst) sec <= 0;
		else sec <= sec==59 ? 0 : (sec+1);
	end
	
	always @(posedge clk or negedge rst) begin
		if(rst==0) min <= 0;
		else if (sec==59)
					min <= min==59 ? 0 : (min+1);
	end
	
	always @(posedge clk or negedge rst) begin
		if(~rst) hrs <= 0;
		else if ({min,sec}=={6'd59,6'd59})
					hrs <= hrs==23 ? 0 : (hrs+1);
	end
	
	always @(posedge clk or negedge rst) begin
		if(~rst) day <= 1;
		else if ({hrs,min,sec}=={5'd23,6'd59,6'd59})
					day <= day==30 ? 0 : (day+1);
	end
	
endmodule