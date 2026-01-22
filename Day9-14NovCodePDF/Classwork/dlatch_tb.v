module tb;
	reg d,e;
	wire q,qbar;
	
	dlatch dut(q,qbar,d,e);
	
	initial begin
		repeat(200) begin
			{e,d} = $random;
			#10;
			$display(e,d,,q);
		end
	
	e=1;d=0;#10;$display(e,d,,q);
	e=0;d=0;#10;$display(e,d,,q);
	e=0;d=1;#10;$display(e,d,,q);
	e=1;d=0;#10;$display(e,d,,q);
	e=1;d=1;#10;$display(e,d,,q);
	end
endmodule
