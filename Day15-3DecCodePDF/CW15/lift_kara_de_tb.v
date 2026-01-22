module tb;
	reg clk,rst,ra,rb,rc,rd;
	wire [1:0] floor;
	
	lift_karade dut(clk,rst,ra,rb,rc,rd,floor);
	
	initial begin	
		clk=0;rst=1;
		ra=0;rb=0;rc=0;rd=0;
		#2;
		rst=0;
	end
	always #5 clk=~clk;
	
	initial begin
		repeat(5) @(negedge clk);
		repeat(30) begin
			@(negedge clk); {ra,rb,rc,rd} = $random;
			@(negedge clk); {ra,rb,rc,rd} = 4'b0000;
			
			repeat(5) @(negedge clk);
		end
		$finish;
	end
endmodule