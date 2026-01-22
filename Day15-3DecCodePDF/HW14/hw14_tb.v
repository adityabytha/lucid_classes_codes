module tb;
	reg clk,rst,ra,rb,rc,rd,re;
	wire [2:0] floor;
	
	hw14 dut(clk,rst,ra,rb,rc,rd,re,floor);
	
	initial begin	
		clk=0;rst=1;
		ra=0;rb=0;rc=0;rd=0;re=0;
		#2;
		rst=0;
	end
	always #5 clk=~clk;
	
	initial begin
		repeat(5) @(negedge clk);
		repeat(30) begin
			@(negedge clk); {ra,rb,rc,rd,re} = $random;
			@(negedge clk); {ra,rb,rc,rd,re} = 5'b00000;
			
			repeat(3) @(negedge clk);
		end
		$finish;
	end
endmodule
