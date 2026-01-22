module tb;
	reg [4:0] tod;
	wire [4:0] dat;
	
	toddat dut(dat,tod);
	
	initial begin
		repeat(10) begin
			tod = $urandom_range(1,28);
			#1;
			$display(tod,,dat);
		end
		tod = 5'd29;
		#1;
		$display(tod,,dat);
		tod = 5'd30;
		#1;
		$display(tod,,dat);
	end
endmodule