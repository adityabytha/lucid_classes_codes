module tb;
	reg clk,rst,load,loadNBA;
	reg [3:0] din,dinNBA;
	wire [15:0] dout;
	
	hw16 dut(.clk(clk),.rst(rst),.load(loadNBA),.din(dinNBA),.dout(dout));
					
	initial begin
		clk=0;rst=1;load=0;loadNBA=0;din=0;dinNBA=0;
		#2;
		rst=0;
	end
	
	always@* loadNBA <= load;
	always@* dinNBA <= din;
	
	always #5 clk=!clk;
	
	initial begin
		repeat(5) @(posedge clk);
		load=1;din=4;@(posedge clk);
		load=0;din=6;@(posedge clk);
		load=1;din=4'hC;@(posedge clk);
		load=1;din=7;@(posedge clk);
		load=0;din=4'hA; @(posedge clk);
		load=0;din=4'hb; @(posedge clk);
		load=0;din=4'h5; @(posedge clk);
		load=0;din=4'h3; @(posedge clk);
		load=0;din=4'h4; @(posedge clk);
		load=1;din=4'hd;@(posedge clk);
		load=1;din=4'he;@(posedge clk);
		load=0;din=4'ha;@(posedge clk);
		load=1;din=4'hd;@(posedge clk);
		load=0;din=4'h4; repeat(5) @(posedge clk);
		$finish;
	end
endmodule