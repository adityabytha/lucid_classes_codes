module tb;
	reg clk,rst,start,startNBA;
	wire done;
	
	always@* startNBA<=start;
	
	mahesh2 dut(clk,rst,startNBA,done);
	
	initial begin
		{clk,start,startNBA} = 0;
		rst=1;
		#2;
		rst=0;
		
		repeat(20) @(posedge clk);
		start=1;@(posedge clk);start=0;
		repeat(20) @(posedge clk);
		start=1;@(posedge clk);start=0;
		repeat(20) @(posedge clk);
		start=1;@(posedge clk);start=0;
		repeat(20) @(posedge clk);
		
		$finish;
		
	end
	
	always #5 clk=!clk;
	
endmodule