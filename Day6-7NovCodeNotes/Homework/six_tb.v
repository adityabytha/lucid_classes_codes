module tb;
	reg a,b,c,d,e,f,g,h;
	wire cout2,cout1,cout0,sum;
	
	//six dut(cout1,cout0,sum,a,b,c,d,e,f);
	eight dut(cout2,cout1,cout0,sum,a,b,c,d,e,f,g,h);
	initial begin
		{a,b,c,d,e,f,g,h} = 8'b11111111;
		#1;
		$display(cout2,cout1,cout0,sum);
	end
	
endmodule