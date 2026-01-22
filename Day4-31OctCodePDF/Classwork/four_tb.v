module tb;
	reg a,b,c,d;
	wire cout1,cout0,sum;
	
	four dut(cout1,cout0,sum,a,b,c,d);
	
	initial begin
		repeat(10) begin
			{a,b,c,d} = $random;
			#1;
			$display(a,b,c,d,,{cout1,cout0,sum});
		end
		{a,b,c,d} = 4'b1111;
		#1;
		$display(a,b,c,d,,{cout1,cout0,sum});
	end
endmodule