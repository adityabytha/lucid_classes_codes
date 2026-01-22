module lift_karade (clk,rst,ra,rb,rc,rd,floor);
	input clk,rst,ra,rb,rc,rd;
	output [1:0] floor;
	enum {A,B,C,D} state;
	enum {UP,DOWN} dir;
	
	`ifdef V1
		assign a2a = ra;
		assign a2b = !ra && rb;
		assign a2c = !ra && !rb && rc;
		assign a2d = !ra && !rb && !rc && rd;
		
		assign b2b = rb;
		assign b2a = (dir==DOWN && !rb && ra) || (dir==UP && ra && !rb && !rc && !rd);
		assign b2c = (dir==UP && !rb && rc) || (dir==DOWN && !ra && !rb && rc);
		assign b2d = (dir==UP && !rb && !rc && rd) || (dir==DOWN && !ra && !rb && !rc && rd);
		
		assign c2c = rc;
		assign c2a = (dir==UP && !rc && !rd && !rb && ra) || (dir==DOWN && !rb && !rc && ra);
		assign c2b = (dir==UP && !rc && !rd && rb) || (dir==DOWN && !rc && rb);
		assign c2d = (dir==UP && !rc && rd) || (dir==DOWN && !rc && !rb && !ra && rd);
		
		assign d2d = rd;
		assign d2a = !rd && !rc && !rb && ra;
		assign d2b = !rd && !rc && rb;
		assign d2c = !rd && rc;
		
		always@(posedge clk or posedge rst) begin
			if(rst) state <= A;
			else case(state)
					A: if(a2a) state<=A;
						else if (a2b) state <= B;
						else if (a2c) state <= C;
						else if (a2d) state <= D;
					B: if(b2b) state<=B;
						else if (b2a) state<=A;
						else if (b2c) state<=C;
						else if (b2d) state<=D;
					C: if (c2c) state<=C;
						else if (c2a) state <= A;
						else if (c2b) state <= B;
						else if (c2d) state <= D;
					D: if (d2d) state<=D;
						else if (d2a) state<=A;
						else if (d2b) state<=B;
						else if (d2c) state<=C;
				endcase
		end
		
		always@(posedge clk or posedge rst) begin
			if(rst) dir <= UP;
			else  
				case(dir)
					UP: case(state)
							A: if(!ra && !rb && !rc && rd) dir<=DOWN;
							B: if (!rb && !rc && rd) dir <= DOWN;
							C: if((!rc && rd) || (rb && !rc && rd)) dir <= DOWN;
						endcase
					DOWN: case(state)
							B: if ((!ra && !rb && rc) || (ra&&!rb)) dir <= UP;
							C: if (ra && !rb && !rc) dir <= UP;
							D: if (ra && !rb && !rc && !rd) dir <= UP;
						endcase
				endcase
		end
	`endif
	
	`ifdef V2
		always@(posedge clk or posedge rst) begin
			if(rst) state<=A;
			else
				case(state)
					A: casex({ra,rb,rc,rd})
						4'b1xxx: state <= A;
						4'b01xx: state <= B;
						4'b001x: state <= C;
						4'b0001: state <= D;
						endcase
					B: case(dir)
						UP: casex({rb,rc,rd,ra})
						4'b1xxx: state <= B;
						4'b01xx: state <= C;
						4'b001x: state <= D;
						4'b0001: state <= A;
						endcase
						DOWN: casex({rb,ra,rc,rd})
						4'b1xxx: state <= B;
						4'b01xx: state <= A;
						4'b001x: state <= C;
						4'b0001: state <= D;
						endcase
					endcase
					C: case(dir)
						UP: casex({rc,rd,rb,ra})
						4'b1xxx: state <= C;
						4'b01xx: state <= D;
						4'b001x: state <= B;
						4'b0001: state <= A;
						endcase
						DOWN: casex({rc,rb,ra,rd})
						4'b1xxx: state <= C;
						4'b01xx: state <= B;
						4'b001x: state <= A;
						4'b0001: state <= D;
						endcase
					endcase
					D: casex({rd,rc,rb,ra})
						4'b1xxx: state <= D;
						4'b01xx: state <= C;
						4'b001x: state <= B;
						4'b0001: state <= A;
					endcase
				endcase
			
		end
	
		always@(posedge clk or posedge rst) begin
		if(rst) dir<= UP;
		else
			case(state)
				A: casex({ra,rb,rc,rd})
						4'b1xxx: dir <= UP;
						4'b01xx: dir <= UP;
						4'b001x: dir <= UP;
						4'b0001: dir <= DOWN;
					endcase
				B: case(dir)
					UP: casex({rb,rc,rd,ra})
						4'b1xxx: dir <= UP;
						4'b01xx: dir <= UP;
						4'b001x: dir <= DOWN;
						4'b0001: dir <= UP;
					endcase
					DOWN: casex({rb,ra,rc,rd})
						4'b1xxx: dir <= DOWN;
						4'b01xx: dir <= UP;
						4'b001x: dir <= UP;
						4'b0001: dir <= DOWN;
					endcase
					endcase
				C: case(dir)
					UP: casex({rc,rd,rb,ra})
						4'b1xxx: dir <= UP;
						4'b01xx: dir <= DOWN;
						4'b001x: dir <= DOWN;
						4'b0001: dir <= UP;
					endcase
					DOWN: casex({rc,rb,ra,rd})
						4'b1xxx: dir <= DOWN;
						4'b01xx: dir <= DOWN;
						4'b001x: dir <= UP;
						4'b0001: dir <= DOWN;
					endcase
					endcase
				D: casex({rd,rc,rb,ra})
						4'b1xxx: dir <= DOWN;
						4'b01xx: dir <= DOWN;
						4'b001x: dir <= DOWN;
						4'b0001: dir <= UP;
					endcase
			endcase
		end
	`endif
	assign floor = state;
endmodule