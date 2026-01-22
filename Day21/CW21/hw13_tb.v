module tb;
	reg clk,rst;
	wire [4:0] day,hrs;
	wire [5:0] min,sec;
	
	hw13 dut (clk,rst,day,hrs,min,sec);
	
	initial begin
		clk=0;
		rst=0;
		#30;
		rst=1;
	end
	
	initial
		begin : CLKGEN
			forever
				begin
					#5;
					clk=~clk;
				end
		end
		
	reg flag;
	initial begin
		flag=0;
		repeat(5) begin
			wait(day==5'd30);
			wait(day==5'd1);
		end
		disable CLKGEN;
		$display("SIM FINISHED");
	end
endmodule