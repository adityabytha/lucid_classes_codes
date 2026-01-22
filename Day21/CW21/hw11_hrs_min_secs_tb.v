module tb;
	reg clk=0;
	reg rst=0;
	wire [4:0] hrs;
	wire [5:0] min;
	wire [5:0] sec;
	
	initial #43 rst=1;
	
	parameter HALF =5;
	parameter FULL=HALF*2;
	
	hw11 #(
			.SIZE1(6),
			.SIZE2(6),
			.SIZE3(5),
			.UL1(59),
			.UL2(59),
			.UL3(23)
		) 
		dut (
			.clk(clk),
			.ten(min),
			.rst(rst),
			.hun(hrs),
			.unit(sec)
		);
		
	always #HALF clk=!clk;
	
	initial begin
		`ifdef M1 repeat(86415) @(posedge clk); `endif
		`ifdef M2 #(24*60*60*FULL+FULL+43); `endif
		`ifdef M3
			fork
				begin
					wait({hrs,min,sec}=={5'd23,6'd59,6'd59});
					disable TIMEOUT;
				end
				begin : TIMEOUT
					#999999;
					$display("Simulation timed out");
					$finish;
				end
			join
		`endif
		
		
		repeat(2) @(posedge clk);
		$display("Simulation finished Gracefully");
		$finish;
		
	end
endmodule