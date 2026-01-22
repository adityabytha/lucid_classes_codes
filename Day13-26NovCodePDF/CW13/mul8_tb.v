module tb;
	reg [7:0] A;
	reg [7:0] B;
	wire [16:0] Y,Yexp;
	integer i,errcnt;
	
	mul8 dut (Y,A,B);
	
	assign Yexp = A * B;
	
	initial begin
		errcnt = 0;
		for(i=1;i<=20;i=i+1) begin
			A=$random;
			B=$random;
			#1;
			if(Y!==Yexp) begin
				errcnt = errcnt+1;
				$display("Failure at Row i=%0d : A=%0d B=%0d Ydut=%0d Yexp=%0d",i,A,B,Y,Yexp);
				//$stop;
			end
		end
		$display("ErrCount=%0d",errcnt);
	end
endmodule