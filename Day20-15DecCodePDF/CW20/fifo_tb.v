module tb;
	reg clk,rst,wr,rd,wrNBA,rdNBA;
	reg [7:0] din,dinNBA;
	wire [7:0] dout;
	wire [3:0] wrptr,rdptr;
	
	always@* wrNBA<=wr;
	always@* rdNBA<=rd;
	always@* dinNBA<=din;
	
	
	fifo dut (clk,rst,wrNBA,rdNBA,dinNBA,dout,wrptr,rdptr);
	
	initial begin
		{clk,wr,rd,din,wrNBA,rdNBA,dinNBA}=0;
		rst=1; #2; rst=0;
	end
	
	always #5 clk=!clk;
	
	initial begin	
		repeat(5) @(posedge clk);
		repeat(12) begin
			@(posedge clk); wr=1;din=$random;
			@(posedge clk); wr=0;
			
			repeat($urandom_range(5,20)) @(posedge clk);	
		end
		
		repeat(12) begin
			@(posedge clk); rd=1;
			@(posedge clk); rd=0;
			repeat($urandom_range(5,20)) @(posedge clk);
		end
		repeat(5) @(posedge clk);
		$finish;
	end
endmodule