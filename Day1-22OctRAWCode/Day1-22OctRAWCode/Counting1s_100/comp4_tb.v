module tb;
reg [3:0] A,B;
wire gt,eq,lt;

comp4 KABALI (gt,eq,lt,A,B);

initial
	begin
	repeat (20)
		begin
		A=$random;
		B=$random;
		#1;
		$display ("A=%d B=%d gt:eq:lt=%b%b%b",A,B,gt,eq,lt);
		end
	end
endmodule