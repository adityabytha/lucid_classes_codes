module tb;
	reg clk,rst,ra,rb,rc,rd;
	reg raNBA=0,rbNBA=0,rcNBA=0,rdNBA=0;
	wire [1:0] floor;
	
	always@* raNBA <= ra;
	always@* rbNBA <= rb;
	always@* rcNBA <= rc;
	always@* rdNBA <= rd;
	
	lift_karade dut(clk,rst,raNBA,rbNBA,rcNBA,rdNBA,floor);
	
	initial begin
		{clk,ra,rb,rc,rd}=0;
		rst=1;
		#2;
		rst=0;
	end

	always #5 clk=!clk;
	
	initial begin
		repeat(5) @(posedge clk);
		repeat(30) begin
			@(posedge clk); {ra,rb,rc,rd}=$random;
			@(posedge clk); {ra,rb,rc,rd}=4'b0000;
			
			repeat(5) @(posedge clk);
		end
	$finish;
	end
	
	enum {A,BU,BD,CU,CD,D} state_txt;
	always@(tb.dut.state) begin
		case(tb.dut.state)
			3'b000: state_txt=A;
			3'b001: state_txt=BU;
			3'b010: state_txt=BD;
			3'b011: state_txt=CU;
			3'b100: state_txt=CD;
			3'b101: state_txt=D;
		endcase
	end
	
endmodule
	