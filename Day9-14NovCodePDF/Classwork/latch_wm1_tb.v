module tb;
	reg m,n;
	wire q,qbar;
	
	latch_wm dut(q,qbar,m,n);
	
	initial begin
		m=0;n=1;#10;$display(m,n,,q,qbar);
		m=1;n=1;#10;$display(m,n,,q,qbar);
		
		m=1;n=0;#10;$display(m,n,,q,qbar);
		m=1;n=1;#10;$display(m,n,,q,qbar);
		
		m=0;n=0;#10;$display(m,n,,tb.dut.a,tb.dut.b,,q,qbar);
		
		m=1;n=1;#10;$display(m,n,,q,qbar);
	end
endmodule	