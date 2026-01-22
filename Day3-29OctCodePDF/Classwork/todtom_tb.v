module tb;
	reg [4:0] tod;
	wire [4:0] tom;
	wire err;
	
	todtom dut(tod,tom,err);
	
	initial begin
		repeat(10) begin
			tod = $urandom_range(1,29);
			#1;
			$display(tod,,tom,,err);
		end
		//corner case
		tod = 30;
		#1;
		$display(tod,,tom,,err);
		//erroenous case
		tod = 0;
		#1;
		$display(tod,,tom,,err);
		tod = 31;
		#1;
		$display(tod,,tom,,err);
	end
endmodule