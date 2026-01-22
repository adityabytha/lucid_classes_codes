module tb;

	reg [4:0] tod;
	reg lastday;
	wire err;
	
	todtom_lastday dut(tod,lastday,err);
	
	initial begin
		repeat(10) begin
			tod = $urandom_range(1,30);
			lastday = $random;
			#1;
			$display(tod,,lastday,,err);
		end
		//errenous cases
		tod = 30;lastday = 0; #1; $display(tod,,lastday,,err);
		tod = 31;lastday = 0; #1; $display(tod,,lastday,,err);
		tod = 0;lastday = 0; #1; $display(tod,,lastday,,err);
		tod = 0;lastday = 1; #1; $display(tod,,lastday,,err);
	end
endmodule