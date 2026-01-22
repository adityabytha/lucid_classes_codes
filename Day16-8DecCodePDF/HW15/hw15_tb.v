module tb;
	reg clk,rst;
	reg [6:0] letter;
	wire eurika_mealy,eurika_moore;

	hw15 dut(clk,rst,letter,eurika_mealy,eurika_moore);
	
	`include "a2z.txt"
	
	reg [6:0] letterNBA=0;
	always #5 clk=!clk;
	
	initial begin
		clk=0;rst=1;letter=0;
		#2;
		rst=0;
	end
	
	always @* letterNBA <= letter;
	
	initial begin
		repeat(5) @(posedge clk);
		letter=A;@(posedge clk);
		letter=D;@(posedge clk);
		letter=I;@(posedge clk);
		letter=T;@(posedge clk);
		letter=Y;@(posedge clk);
		letter=A;@(posedge clk);
		letter=D;@(posedge clk);
		letter=I;@(posedge clk);
		letter=F;@(posedge clk);
		letter=A;@(posedge clk);
		letter=D;@(posedge clk);
		letter=I;@(posedge clk);
		letter=M;@(posedge clk);
		$finish;
	end
endmodule