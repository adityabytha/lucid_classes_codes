module tb;
	reg clk,rst,load;
	reg [3:0] din;
	wire [7:0] dout;
	
	reg [3:0] din_nba;
	reg load_nba;
	
	load_nibble dut(clk,rst,load_nba,din_nba,dout);
	

	
	initial begin	
		clk=0;rst=1;din=0;load=0;
		#2;
		rst=0;
	end
	
	always@* begin
		load_nba<=load;
		din_nba<=din;
	end
	
	always #5 clk=!clk;
	
	initial begin
		//repeat(5) @(negedge clk);
		repeat(10) begin
			@(posedge clk);
			//load = $random;
			din = $random;
			//@(negedge clk);
		end
		@(posedge clk);
		$finish;
	end
	
	initial begin
		@(posedge clk);load=0;
		@(posedge clk);load=1;
		@(posedge clk);load=0;
		@(posedge clk);load=0;
		@(posedge clk);load=1;
		@(posedge clk);load=0;
		@(posedge clk);load=0;
		@(posedge clk);load=1;
		@(posedge clk);load=0;
		@(posedge clk);load=0;
	end
	
endmodule