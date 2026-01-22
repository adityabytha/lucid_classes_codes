module toddat (dat,tod);
	input [4:0] tod;
	output [4:0] dat;
	
	wire [4:0] b1,b2,dat;
	
	assign b1 = tod + 5'd2;
	assign s1 = tod==29;
	assign b2 = s1 ? 1 : b1;
	assign s2 = tod==30;
	assign dat = s2 ? 2 : b2;
	
	//wire [4:0] tom,dat;
	//todtom FIRST(tod,tom,err1);
	//todtom SECND(tom,dat,err2);
	
endmodule