module tb;
	reg clk,rst;
	wire [2:0] cnt;
	
	mod5_again dut(clk,rst,cnt);
	//mod5 dut(clk,rst,cnt);
	
	initial begin
		clk=0;#5;
		clk=1;#5;
		clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;clk=0;#5;
		clk=1;#5;
	end
	
	initial begin
		#12;
		rst=1;
		#2;
		rst=0;
	end
endmodule 