module max_mid_min ( max,mid,min,A,B,C);
	input [7:0] A,B,C;
	output [7:0] max,mid,min;
	wire [7:0] tmin1,tmin2,tmax1;
	mm M1(tmax1,tmin1,A,B);
	mm M2(max,tmin2,tmax1,C);
	mm M3(mid,min,tmin2,tmin1);
	
	
/*	always@(A or B or C) begin
		if((A>B) && A>C) begin
			max = A;
			if(B>C) begin
				mid = B;
				min = C;
			end
		end else if((B>C) && B>A) begin
			max = B;
			if(A>C) begin
				mid = A;
				min = C;
			end
		end else if((C>A) && C>B) begin
			max = C;
			if(A>B) begin
				mid = A;
				min = B;
			end
		end
	end*/
	
	
endmodule