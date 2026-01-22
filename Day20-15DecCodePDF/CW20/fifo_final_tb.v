module tb;
	reg clk,rst,wr,rd,wrNBA,rdNBA;
	parameter DEPTHTB=10;
	parameter WIDTHTB=8;
	parameter POINTERSIZETB=4;
	
	reg [WIDTHTB-1:0] din,dinNBA;
	wire [WIDTHTB-1:0] dout;
	wire [POINTERSIZETB-1:0] wrptr,rdptr;
	
	always@* wrNBA<=wr;
	always@* rdNBA<=rd;
	always@* dinNBA<=din;
	
	fifo_final #(.DEPTH(DEPTHTB),
				 .WIDTH(WIDTHTB),
				 .POINTERSIZE(POINTERSIZETB)
				)
				dut
				(clk,rst,wrNBA,rdNBA,dinNBA,dout,wrptr,rdptr);
				
				
	initial begin
		{clk,wr,rd,din,wrNBA,rdNBA,dinNBA} = 0;
		rst=1; #2; rst=0;
		
	end
	
	always #5 clk=!clk;
	
	initial begin
		repeat(5) @(posedge clk);
		repeat(5) begin
			@(posedge clk); wr=1;din=$random;
			@(posedge clk); wr=0;
			repeat($urandom_range(5,20)) @(posedge clk);	
		end
		
		repeat(5) @(posedge clk);
		@(posedge clk); {wr,rd}=2'b11;din=$random;
		@(posedge clk); {wr,rd}=2'b00;
		repeat(5) @(posedge clk);
		
		$finish;
	end
endmodule