module mmmmm ( max,midH,mid,midL,min,A,B,C,D,E);
	input [7:0] A,B,C,D,E;
	output [7:0] max,midH,mid,midL,min;
	
	wire [7:0] tmax1,tmidh,tmidl,tmin,tmin1;
	mmmm M1(tmax1,tmidh,tmidl,tmin,A,B,C,D);
	mmmm M2(midH,mid,midL,min,tmin1,tmidh,tmidl,tmin);
	mm   M3(max,tmin1,tmax1,E);
	
endmodule