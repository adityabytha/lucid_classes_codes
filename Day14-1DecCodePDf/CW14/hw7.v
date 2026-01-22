module hw7 (Q,R,Y,I,N,mul,div);
	input [7:0] I;
	input [1:0] N;
	input mul,div;
	output reg [10:0] Y;
	output reg [7:0] Q,R;
	
	wire [10:0] Ymul;
	wire [7:0] YQ,YR;
	
	assign Ymul = I * (2**N);
	assign YQ = I / (2**N);
	assign YR = I % (2**N);
	
	always@* begin
		Y=0;
		Q=0;
		R=0;
		case({mul,div})
			2'b01: begin
					Q=YQ;
					R=YR;
				end
			2'b10: Y =Ymul;
			2'b11: begin
					Y=Ymul;
					Q=YQ;
					R=YR;
				end
		endcase
	end
endmodule