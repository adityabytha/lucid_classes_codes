module hw14 (clk,rst,ra,rb,rc,rd,re,floor);
	input clk,rst,ra,rb,rc,rd,re;
	output [2:0] floor;
	enum {A,B,C,D,E} state;
	enum {UP,DOWN} dir;
	
	always@(posedge clk or posedge rst) begin
			if(rst) state<=A;
			else
				case(state)
					A: casex({ra,rb,rc,rd,re})
						5'b1xxxx: state <= A;
						5'b01xxx: state <= B;
						5'b001xx: state <= C;
						5'b0001x: state <= D;
						5'b00001: state <= E;
						endcase
					B: case(dir)
						UP:casex({rb,rc,rd,re,ra})
							5'b1xxxx: state <= B;
							5'b01xxx: state <= C;
							5'b001xx: state <= D;
							5'b0001x: state <= E;
							5'b00001: state <= A;
							endcase
						DOWN:casex({rb,ra,rc,rd,re})
							5'b1xxxx: state <= B;
							5'b01xxx: state <= A;
							5'b001xx: state <= C;
							5'b0001x: state <= D;
							5'b00001: state <= E;
							endcase
					endcase
					C: case(dir)
						UP:casex({rc,rd,re,rb,ra})
							5'b1xxxx: state <= C;
							5'b01xxx: state <= D;
							5'b001xx: state <= E;
							5'b0001x: state <= B;
							5'b00001: state <= A;
							endcase
						DOWN:casex({rc,rb,ra,rd,re})
							5'b1xxxx: state <= C;
							5'b01xxx: state <= B;
							5'b001xx: state <= A;
							5'b0001x: state <= D;
							5'b00001: state <= E;
							endcase
					endcase
					D: case(dir)
						UP:casex({rd,re,rc,rb,ra})
							5'b1xxxx: state <= D;
							5'b01xxx: state <= E;
							5'b001xx: state <= C;
							5'b0001x: state <= B;
							5'b00001: state <= A;
							endcase
						DOWN:casex({rd,rc,rb,ra,re})
							5'b1xxxx: state <= D;
							5'b01xxx: state <= C;
							5'b001xx: state <= B;
							5'b0001x: state <= A;
							5'b00001: state <= E;
							endcase
						endcase
					E: casex({re,rd,rc,rb,ra})
							5'b1xxxx: state <= E;
							5'b01xxx: state <= D;
							5'b001xx: state <= C;
							5'b0001x: state <= B;
							5'b00001: state <= A;
							endcase
				endcase
	end
	
	always@(posedge clk or posedge rst) begin
		if(rst) dir<= UP;
		else
			case(state)
				A: casex({ra,rb,rc,rd,re})
						5'b1xxxx: dir <= UP;
						5'b01xxx: dir <= UP;
						5'b001xx: dir <= UP;
						5'b0001x: dir <= UP;
						5'b00001: dir <= DOWN;
						endcase
				B: case(dir)
					UP: casex({rb,rc,rd,re,ra})
						5'b1xxxx: dir <= UP;
						5'b01xxx: dir <= UP;
						5'b001xx: dir <= UP;
						5'b0001x: dir <= DOWN;
						5'b00001: dir <= UP;
						endcase
					DOWN: casex({rb,ra,rc,rd,re})
						5'b1xxxx: dir <= DOWN;
						5'b01xxx: dir <= UP;
						5'b001xx: dir <= UP;
						5'b0001x: dir <= UP;
						5'b00001: dir <= DOWN;
						endcase
					endcase
				C: case(dir)
					UP: casex({rc,rd,re,rb,ra})
						5'b1xxxx: dir <= UP;
						5'b01xxx: dir <= UP;
						5'b001xx: dir <= DOWN;
						5'b0001x: dir <= DOWN;
						5'b00001: dir <= UP;
						endcase
					DOWN: casex({rc,rb,ra,rd,re})
						5'b1xxxx: dir <= DOWN;
						5'b01xxx: dir <= DOWN;
						5'b001xx: dir <= UP;
						5'b0001x: dir <= UP;
						5'b00001: dir <= DOWN;
						endcase
					endcase
				D: case(dir)
					UP: casex({rd,re,rc,rb,ra})
						5'b1xxxx: dir <= UP;
						5'b01xxx: dir <= DOWN;
						5'b001xx: dir <= DOWN;
						5'b0001x: dir <= DOWN;
						5'b00001: dir <= UP;
						endcase
					DOWN: casex({rd,rc,rb,ra,re})
						5'b1xxxx: dir <= DOWN;
						5'b01xxx: dir <= DOWN;
						5'b001xx: dir <= DOWN;
						5'b0001x: dir <= UP;
						5'b00001: dir <= DOWN;
						endcase
					endcase
				E: casex({re,rd,rc,rb,ra})
						5'b1xxxx: dir <= DOWN;
						5'b01xxx: dir <= DOWN;
						5'b001xx: dir <= DOWN;
						5'b0001x: dir <= DOWN;
						5'b00001: dir <= UP;
						endcase
			endcase
	end

	assign floor = state;
endmodule