module PMUX #( parameter WIDTH = 8, parameter N = 4)
(
	input [N*WIDTH - 1:0] in,
	input [$clog2(N) - 1:0] sel,
	output reg [WIDTH -1:0] out
);
	integer i;
	always @(*)
	begin
		out = {WIDTH{1'b0}};
		for (i=0;i<N;i=i+1)
		begin
			if (sel == i)
				out = in[i*WIDTH+: WIDTH];
		end
	end
endmodule
	