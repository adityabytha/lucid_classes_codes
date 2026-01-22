module tb;
	reg clk,rst;
	reg [6:0] letter;
	wire eurikamealy,eurikamoore;
	
	`include "a2z.txt"
	
	reg [6:0] letterNBA=0;
	
	homework dut(clk,rst,letter,eurikamealy,eurikamoore);
	
	always #5 clk=!clk;
	
	initial begin
		clk=0;rst=1;letter=0;
		#2;
		rst=0;
	end
	
	always @* letterNBA <= letter;
	
	initial begin
		repeat(5) @(posedge clk);
		letter=H;@(posedge clk);
		letter=O;@(posedge clk);
		letter=M;@(posedge clk);
		letter=E;@(posedge clk);
		letter=W;@(posedge clk);
		letter=O;@(posedge clk);
		letter=R;@(posedge clk);
		letter=K;#2;
		letter=J;#2;
		letter=K;#2;
		letter=M;#2;
		letter=K;@(posedge clk);
		letter=F;@(posedge clk);
		letter=R;@(posedge clk);
		letter=H;@(posedge clk);
		letter=O;@(posedge clk);
		letter=M;@(posedge clk);
		$finish;
	end
endmodule