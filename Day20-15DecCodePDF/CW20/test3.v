module tb;
	reg [1:0] i;
	
	initial begin
		for(i=0;i<=2;i=i+1) begin
			$display(i,":raja");
		end
		$display("Outside: %d",i);
		
	end
endmodule