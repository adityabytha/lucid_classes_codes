module tb;
	reg clk,rst,start=0,startNBA=0;
	reg [7:0] din=0,dinNBA=0;
	wire dout;
	
	always@* dinNBA <= din;
	always@* startNBA <= start;
	
	hw17 dut(clk,rst,startNBA,dinNBA,dout);
	
	initial begin	
		clk=0;
		rst=1;
		#2;
		rst=0;
	end
	
	always #5 clk=!clk;
	
	initial begin
		repeat(20) begin
			repeat(5) @(posedge clk);
			start = 1; din=$random;
			@(posedge clk); start=0;
			repeat(15) @(posedge clk);
			
		end
		$finish;
	end
endmodule