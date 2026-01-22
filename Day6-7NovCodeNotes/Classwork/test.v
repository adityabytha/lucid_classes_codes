module tb;
	initial begin
		`ifdef SHARUKH
			$display("Raja");
		`endif
		`ifdef KABALI
			$display("Bandi");
		`endif
	end
endmodule