module square_wave (
    input  wire clk_use,
	 input sample_req,
    output  [15:0] sig_out
);

    // Address counter for waveform phase
    reg [7:0] addr = 0;
	 reg [15:0] dat;
	 assign sig_out =dat;
    always @(posedge clk_use) begin
            addr <= addr + 1'b1;  // increment phase index
            // output high for first half, low for second half
				if(sample_req) begin
            if (addr < 50)
                dat <= 16'h8000;  // all bits high (max amplitude)
            else if(addr>50 && addr<100)
                dat <= 16'h7FFF;  // all bits low (min amplitude)
				else addr<=0;
				end
        end

endmodule
