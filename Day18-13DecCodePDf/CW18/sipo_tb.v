module tb;
	reg clk,rst,start,startNBA;
	reg din,dinNBA;
	wire [7:0] dout;
	
	always@* startNBA<=start;
	always@* dinNBA<=din;
	
	sipo dut(clk,rst,startNBA,dinNBA,dout);
	
	initial begin
		clk=0;rst=1;start=0;startNBA=0;din=0;dinNBA=0;
		#2;
		rst=0;
	end
	always #5 clk=!clk;
	
	initial begin
		repeat(10) begin
			repeat(5) @(posedge clk);
			start=1;din=$random;@(posedge clk);
			start=0;din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			din=$random;@(posedge clk);
			repeat(5) @(posedge clk);
		end
		$finish;
	end
endmodule