module dff (clk,rst,d,q);
input clk,rst,d;
output q;
reg q;
always @(posedge clk or posedge rst)
begin
	if (rst) q<=0;
	else     q<=d;
end

endmodule