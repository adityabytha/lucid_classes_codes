module mmmm ( max,midH,midL,min,A,B,C,D);
	input [7:0] A,B,C,D;
	output [7:0] max,midH,midL,min;
	wire [7:0] tmax1,tmid1,tmin1,tmin2;
	max_mid_min M1(tmax1,tmid1,tmin1,A,B,C);
	mm M3		  (max,tmin2,tmax1,D);
	max_mid_min M2(midH,midL,min,tmid1,tmin1,tmin2);
	
	
endmodule