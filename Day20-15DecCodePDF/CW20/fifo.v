module fifo(clk,rst,wr,rd,din,dout,wrptr,rdptr);
	input clk,rst,wr,rd;
	input [7:0] din;
	output reg [7:0] dout;
	output reg [3:0] wrptr,rdptr;
	
	parameter STARTBOXNO = 3;
	parameter N=12;
	
	enum {EMPTY,PARTIAL,FULL} state;
	
	wire splwr,splrd;
	wire [3:0] wrptrnext,rdptrnext;
	
	assign splwr = wr && (wrptr+1==rdptr);
	assign splrd = rd && (rdptr+1==wrptr);
	
	always@(posedge clk or posedge rst) begin
		if(rst) state <= EMPTY;
		else 
			case(state)
				EMPTY: state <= wr ? PARTIAL : EMPTY;
				PARTIAL: case({splwr,splrd})
							2'b01: state <= EMPTY;
							2'b10: state <= FULL;
							2'b00,2'b11: state <= PARTIAL;
						endcase
				FULL: state <= rd ? PARTIAL : FULL;
			endcase
	end
	
	assign wrptrnext = (wrptr==N) ? 1 : (wrptr+1);
	assign rdptrnext = (rdptr==N) ? 1 : (rdptr+1);
	
	always@(posedge clk or posedge rst) begin
		if(rst) wrptr <= STARTBOXNO;
		else
			case(state)
				EMPTY,PARTIAL: wrptr <= wr ? (wrptrnext) : wrptr;
				FULL : wrptr <= wrptr;
			endcase
			
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) rdptr <= STARTBOXNO;
		else
			case(state)
				FULL,PARTIAL: rdptr <= rd ? rdptrnext : rdptr;
				EMPTY: rdptr <= rdptr;
			endcase
	end
	
	`ifdef V1
		reg [7:0] box1,box2,box3,box4,box5,box6,box7,box8,box9,box10;
		`include "box1.txt"
		`include "box2.txt"
		`include "box3.txt"
		`include "box4.txt"
		`include "box5.txt"
		`include "box6.txt"
		`include "box7.txt"
		`include "box8.txt"
		`include "box9.txt"
		`include "box10.txt"
		
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 8'bxxxx_xxxx;
			else
				case(state)
					EMPTY: dout<=dout;
					PARTIAL,FULL: if (rd)
									case(rdptr)
										1:dout<=box1;
										2:dout<=box2;
										3:dout<=box3;
										4:dout<=box4;
										5:dout<=box5;
										6:dout<=box6;
										7:dout<=box7;
										8:dout<=box8;
										9:dout<=box9;
										10:dout<=box10;
									endcase
								else dout<=dout;
				endcase
		end
		
	`endif
	
	`ifdef V2
		integer i;
		reg [7:0] box[1:N];
		
		always@(posedge clk or posedge rst) begin
			if(rst) for(i=1;i<=N;i=i+1) box[i]<=8'bxxxx_xxxx;
			else
				case(state)
					EMPTY,PARTIAL: if(wr) box[wrptr] <= din;
				endcase
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) dout <= 8'bxxxx_xxxx;
			else
				case(state)
					PARTIAL,FULL: if(rd) dout <= box[rdptr];
				endcase
		end
		
	`endif
	
endmodule