module add_signal (
    input sel,
	
    input  [23:0] sig_in,
    input  [15:0] noise,
    output [23:0] sig_out
);    
reg [23:0] sum,temp;
	 assign sig_out=sel?(sig_in+noise[15:8]):sig_in;

endmodule
