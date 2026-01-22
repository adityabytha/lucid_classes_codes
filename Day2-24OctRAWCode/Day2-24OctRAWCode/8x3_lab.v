module lab;
reg f1,m1,b1,s1,f,m,y,s;
wire y2,y1,y0;

eightxthree_msbpe KABALI (y2,y1,y0,f1,m1,b1,s1,f,m,y,s);

initial
begin
$display("76543210");
	repeat(20)
		begin
		{f1,m1,b1,s1,f,m,y,s}=$random;
		#1;
		$display(f1,m1,b1,s1,f,m,y,s,,,,{y2,y1,y0});
		end

end

endmodule