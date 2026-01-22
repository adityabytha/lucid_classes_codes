module comp2(gt,eq,lt,a1,a0,b1,b0);
	input a1,a0,b1,b0;
	output gt,eq,lt;
	
	not G1(a0bar,a0);
	not G2(a1bar,a1);
	not G3(b0bar,b0);
	not G4(b1bar,b1);
	
	and G5(p1,a0,b1bar,b0bar);
	and G6(p2,a1,b1bar);
	and G7(p3,a1,a0,b0bar);
	or  G8(gt,p1,p2,p3);
	
	and T1(t1,a1bar,a0bar,b0);
	and T2(t2,a1bar,b1);
	and T3(t3,a0bar,b1,b0);
	or  T4(lt,t1,t2,t3);
	
	and E1(e1,a1bar,a0bar,b1bar,b0bar);
	and E2(e2,a1bar,a0,b1bar,b0);
	and E3(e3,a1,a0,b1,b0);
	and E4(e4,a1,a0bar,b1,b0bar);
	or  E5(eq,e1,e2,e3,e4);
	
endmodule
	