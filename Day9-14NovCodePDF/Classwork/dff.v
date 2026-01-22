module dff(clk,d,q,qbar);
	input clk,d;
	output q,qbar;
	
	wire clkbar,q1,q1bar,q,qbar;
	
	not G1 (clkbar,clk);
	dlatch MASTER (q1,q1bar,d,clkbar);
	dlatch SLAVE  (q,qbar,q1,clk);
	
endmodule