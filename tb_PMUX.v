module tb_PMUX;
	parameter WIDTH = 3;
	parameter N = 4;
	
	reg [N*WIDTH - 1:0] in;
	reg [$clog2(N) - 1:0] sel;
	wire [WIDTH -1:0] out;
	
	PMUX #(WIDTH,N) DUT(.in(in), .sel(sel), .out(out));
	integer i;
	initial begin
		$display("Starting Parameterized MUX test");
		in = {8'hDD, 8'hCC, 8'hBB, 8'hAA};
		for (i=0;i<N;i=i+1) 
		begin
			sel = i;
			#10;
			if (out!= in[i*WIDTH+: WIDTH])
				$display("FAIL sel=%0d out=%h", i, out);
			else
				$display("PASS sel=%0d out=%h", i, out);		
		end
		$finish;
	end
endmodule 