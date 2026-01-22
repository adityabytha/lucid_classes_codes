module lab;
reg[3:0] A,B;
wire [3:0]S;
wire cout;
integer i;

rca4bit KABALI (cout,S,A,B);

initial
	begin
	//repeat(30)
		for(i=0;i<=255;i=i+1)
		begin
		
		//A=$random;
		//B=$random;
		{A,B}=i;//11111111
		#1; //wait for 1 unit of time
		$display (A,,B,,{cout,S});
		end
	end
	
endmodule
