module add_signal (
    input sel,
    input  [23:0] sig_in,
    input  [23:0] noise,
    output [23:0] sig_out
);    
reg [23:0] sum;
    // Use wider internal sum to catch overflow
	 always@(*) begin
	 if(sel) 
		sum <=sig_in+noise;
	 else 
		sum<=sig_in;
	end

    // Saturate at 24-bit max if overflow occurs
    assign sig_out = (sum > 24'hFFFFFF) ? 24'hFFFFFF : sum[23:0];
endmodule
