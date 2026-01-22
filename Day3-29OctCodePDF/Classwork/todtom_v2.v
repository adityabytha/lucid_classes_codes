module todtom_lastday(tod,lastday,err);
	input [4:0] tod;
	input lastday;
	output err;
	
	assign t1 = lastday ? 0 : 1;
	assign t2 = tod == 31;
	assign t3 = tod == 0;
	assign t4 = t2 ? t1 : 0;
	assign err = t3 ? 1 : t4;
	
endmodule