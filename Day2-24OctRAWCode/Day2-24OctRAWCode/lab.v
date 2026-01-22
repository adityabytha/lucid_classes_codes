module lab();//zero inputs and outputs

wire y1,y0;
reg  f,m,y,s;


fmys BOLLYWOOD (y1,y0,f,m,y,s);

initial
begin
	repeat(10)
		begin
		//$display ("Raja");
		{f,m,y,s}=$random;
		#1;//wait for 1 unit of time
		$display (f,m,y,s,,,y1,y0);
		end
end

endmodule