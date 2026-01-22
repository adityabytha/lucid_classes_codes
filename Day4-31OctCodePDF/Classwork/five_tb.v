module tb;
	reg a,b,c,d,e;
	wire cout1,cout0,sum;
	
	five dut(cout1,cout0,sum,a,b,c,d,e);
	
	initial begin
		repeat(10) begin
			{a,b,c,d,e} = $random;
			#1;
			$display(a,b,c,d,e,,{cout1,cout0,sum});
		end
		{a,b,c,d,e} = 5'b11111;
		#1;
		$display(a,b,c,d,e,,{cout1,cout0,sum});
	end
endmodule