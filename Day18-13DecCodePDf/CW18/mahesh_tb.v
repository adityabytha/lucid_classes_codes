module tb;
	reg clk,rst,rajesh,rajeshNBA;
	wire ujwal;
	
	always@* rajeshNBA<=rajesh;
	
	mahesh dut(clk,rst,rajeshNBA,ujwal);
	
	initial begin
		{clk,rajesh,rajeshNBA} = 0;
		rst=1;
		#2;
		rst=0;
		
		repeat(20) @(posedge clk);
		rajesh=1;@(posedge clk);rajesh=0;
		repeat(20) @(posedge clk);
		rajesh=1;@(posedge clk);rajesh=0;
		repeat(20) @(posedge clk);
		rajesh=1;@(posedge clk);rajesh=0;
		repeat(20) @(posedge clk);
		
		$finish;
		
	end
	
	always #5 clk=!clk;
	
endmodule