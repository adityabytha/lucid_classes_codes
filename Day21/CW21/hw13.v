module hw13 (
	input clk,rst,
	output reg [4:0] day,
	output reg [4:0] hrs,
	output reg [5:0] min,
	output reg [5:0] sec
	);
	
	enum {ODD,EVEN} state;
	
	function [5:0] nextval;
		input [5:0] sig;
		input [5:0] UL;
		begin
			nextval = sig==UL ? 0 : sig+1;
		end
	endfunction
	
	always@(posedge clk or negedge rst) begin
		if(!rst) sec <=0;
		else sec <= nextval(sec,59);
	end
	
	always@(posedge clk or negedge rst) begin
		if(!rst) min <=0;
		else if(sec==59) min <= nextval(min,59);
	end
	
	always@(posedge clk or negedge rst) begin
		if(!rst) hrs<=0;
		else if ({min,sec}=={6'd59,6'd59})
					hrs <= nextval(hrs,23);
	end
	
	always@(posedge clk or negedge rst) begin
		if(!rst) day <=1;
		else
			case(state)
				ODD: if ({hrs,min,sec}=={5'd23,6'd59,6'd59})
						day <= day==31 ? 1 : day+1;
				EVEN: if ({hrs,min,sec}=={5'd23,6'd59,6'd59})
						day <= day==30 ? 1 : day+1;
			endcase
	end
	
	always@(posedge clk or negedge rst) begin
		if(~rst) state <= ODD;
		else 
			case(state)
				ODD: if ({day,hrs,min,sec}=={5'd31,5'd23,6'd59,6'd59})
						state<=EVEN;
					else state <= state;
				EVEN: if ({day,hrs,min,sec}=={5'd30,5'd23,6'd59,6'd59})
						state<=ODD;
					else state <= state;
			endcase
	end
	
endmodule