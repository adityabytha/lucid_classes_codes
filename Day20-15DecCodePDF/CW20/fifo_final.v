module fifo_final(clk,rst,wr,rd,din,dout,wrptr,rdptr);
	input clk,rst,wr,rd;
	parameter DEPTH=12;
	parameter WIDTH=8;
	parameter POINTERSIZE=4;
	
	input [WIDTH-1:0] din;
	output reg [WIDTH-1:0] dout;
	output reg [POINTERSIZE-1:0] wrptr,rdptr;
	
	parameter STARTBOXNO=3;
	
	enum {EMPTY,PARTIAL,FULL} state;
	
	wire splwr,splrd;
	wire [POINTERSIZE-1:0] wrptrnext,rdptrnext;
	integer i;
	
	reg [WIDTH-1:0] box[1:DEPTH-1];
	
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
			endcase
			
	end
	
	assign wrptrnext = wrptr==DEPTH ? 1 : wrptr+1;
	assign rdptrnext = rdptr==DEPTH ? 1 : rdptr+1;
	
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
	
	always@(posedge clk or posedge rst) begin
			if(rst) for(i=1;i<=DEPTH;i=i+1) box[i]<=8'bxxxx_xxxx;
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
endmodule