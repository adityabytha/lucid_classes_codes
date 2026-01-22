module tb;
	reg i,s;
	wire y1,y0;
	
	demux dut (y1,y0,i,s);
				
	initial begin
		repeat(20) begin
			i=$random;
			s=$random;
			#1;
			$display("s=%b, i=%b,y1=%b,y0=%b",s,i,y1,y0);
		end
	end
endmodule