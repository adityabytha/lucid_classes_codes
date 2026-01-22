module tb;
	reg clk,rst;
	wire [4:0] day,hrs;
	wire [5:0] min,sec;
	
	hw12 dut( clk,rst,day,hrs,min,sec);
	
	initial begin
		clk=0;rst=0;
		#30;
		rst=1;
	end
	
	`ifdef NEW
	begin : CLKGEN
		always begin
			#5;
			clk=!clk;
		end
	end
	`endif
	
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
		wait({day,hrs,min,sec}=={5'd5,5'd23,6'd59,6'd59});
		#3;
		flag=1;
		force tb.dut.day=25;
		repeat(200000) @(posedge clk);
		flag=0;
		release tb.dut.day;
		
		wait({day,hrs,min,sec}=={5'd30,5'd23,6'd59,6'd59});
		
		repeat(5) @(posedge clk);
		disable CLKGEN;
		$display("Sim Finished");
	end
endmodule