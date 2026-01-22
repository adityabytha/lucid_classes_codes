module tb;
	reg f,m,y,s;
	wire y1,y0;
	
	fmys dut (y1,y0,f,m,y,s);
	
	initial begin
		repeat(20) begin
			{f,m,y,s} = $random;
			#1;
			$display("%b%b%b%b  %d",f,m,y,s,{y1,y0});
		end
	end
endmodule