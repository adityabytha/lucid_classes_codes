`ifdef OLD
module hw11(clk,rst,hun,ten,unit);
	parameter SIZE1=4;
	parameter SIZE2=4;
	parameter SIZE3=4;
	parameter UL1=9;
	parameter UL2=9;
	parameter UL3=9;
	
	input clk,rst;
	output [SIZE1-1:0] unit;
	output [SIZE2-1:0] ten;
	output [SIZE3-1:0] hun;
	
	reg [SIZE1-1:0] unit;
	reg [SIZE2-1:0] ten;
	reg [SIZE3-1:0] hun;
	
`endif

`ifdef ANSIC
module hw11 #(
	parameter SIZE1=4,
	parameter SIZE2=4,
	parameter SIZE3=4,
	parameter UL1=9,
	parameter UL2=9,
	parameter UL3=9
	) (
	input clk,rst,
	output reg [SIZE1-1:0] unit,
	output reg [SIZE2-1:0] ten,
	output reg [SIZE3-1:0] hun
	);

`endif

	always@(posedge clk or posedge rst) begin
		if(!rst) unit<=0;
		else unit <= unit==UL1 ? 0 : unit+1;
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst==0) ten<=0;
		else if(unit==UL1)
			ten <= ten==UL2 ? 0 : ten+1;
	end

	always@(posedge clk or posedge rst) begin
		if(~rst) hun<=0;
		else if (ten==UL2 && unit==UL1)
			hun <= hun==UL3 ? 0 : hun+1;
	end
endmodule

