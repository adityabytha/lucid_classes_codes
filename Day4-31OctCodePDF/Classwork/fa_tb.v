module tb;
	reg a,b,c;
	wire cout,sum;
	
	fa FA1(cout,sum,a,b,c);
	
	initial begin
		repeat(10) begin
			{a,b,c} = $random;
			#1;
			$display(a,b,c,,{cout,sum});
		end
	end
endmodule