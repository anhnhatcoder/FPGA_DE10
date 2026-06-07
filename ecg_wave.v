module ecg_wave(
    input  wire clk_use,
	 input sample_req,
    output [15:0] sig_out
);

	 reg [15:0] last_samp;
    (* ramstyle = "M10K" *)reg [15:0] romdata[0:99];
	 reg [6:0] addr=0;
    assign sig_out= last_samp;

	 initial begin
romdata[0]  = 16'h048d;
romdata[1]  = 16'h040b;
romdata[2]  = 16'h040b;
romdata[3]  = 16'h038a;
romdata[4]  = 16'h048d;
romdata[5]  = 16'h0c23;
romdata[6]  = 16'h13ba;
romdata[7]  = 16'hf4ef;
romdata[8]  = 16'he857;
romdata[9]  = 16'h5173;
romdata[10] = 16'h153f;
romdata[11] = 16'h0ca5;
romdata[12] = 16'h091a;
romdata[13] = 16'hfcf7;
romdata[14] = 16'he270;
romdata[15] = 16'hc5b2;
romdata[16] = 16'hc9df;
romdata[17] = 16'he9ed;
romdata[18] = 16'h0000;
romdata[19] = 16'h0580;
romdata[20] = 16'h0c31;
romdata[21] = 16'h10de;
romdata[22] = 16'h1323;
romdata[23] = 16'h10e4;
romdata[24] = 16'h0dce;
romdata[25] = 16'h0b88;
romdata[26] = 16'h0a23;
romdata[27] = 16'h070e;
romdata[28] = 16'h048a;
romdata[29] = 16'h0287;
romdata[30] = 16'h00c9;
romdata[31] = 16'hff28;
romdata[32] = 16'hfd7f;
romdata[33] = 16'hfc20;
romdata[34] = 16'hfb37;
romdata[35] = 16'hfa00;
romdata[36] = 16'hf953;
romdata[37] = 16'hf930;
romdata[38] = 16'hf93f;
romdata[39] = 16'hf9c0;
romdata[40] = 16'hfa2f;
romdata[41] = 16'hfab4;
romdata[42] = 16'hfb08;
romdata[43] = 16'hfb4b;
romdata[44] = 16'hfbe3;
romdata[45] = 16'hfc5e;
romdata[46] = 16'hfc89;
romdata[47] = 16'hfcd0;
romdata[48] = 16'hfd1d;
romdata[49] = 16'hfd55;
romdata[50] = 16'hfd99;
romdata[51] = 16'hfdcd;
romdata[52] = 16'hfe0e;
romdata[53] = 16'hfe2f;
romdata[54] = 16'hfe53;
romdata[55] = 16'hfe88;
romdata[56] = 16'hfea8;
romdata[57] = 16'hfed4;
romdata[58] = 16'hfef6;
romdata[59] = 16'hff36;
romdata[60] = 16'hff4f;
romdata[61] = 16'hff69;
romdata[62] = 16'hff99;
romdata[63] = 16'hffb4;
romdata[64] = 16'hffd3;
romdata[65] = 16'hfff6;
romdata[66] = 16'h000f;
romdata[67] = 16'h002a;
romdata[68] = 16'h0048;
romdata[69] = 16'h0063;
romdata[70] = 16'h0081;
romdata[71] = 16'h00a5;
romdata[72] = 16'h00c6;
romdata[73] = 16'h00e4;
romdata[74] = 16'h0102;
romdata[75] = 16'h0116;
romdata[76] = 16'h0125;
romdata[77] = 16'h013d;
romdata[78] = 16'h0150;
romdata[79] = 16'h015e;
romdata[80] = 16'h016a;
romdata[81] = 16'h017b;
romdata[82] = 16'h018b;
romdata[83] = 16'h0198;
romdata[84] = 16'h01a4;
romdata[85] = 16'h01b1;
romdata[86] = 16'h01bf;
romdata[87] = 16'h01ce;
romdata[88] = 16'h01db;
romdata[89] = 16'h01e7;
romdata[90] = 16'h01f2;
romdata[91] = 16'h01fe;
romdata[92] = 16'h020a;
romdata[93] = 16'h0214;
romdata[94] = 16'h021c;
romdata[95] = 16'h0224;
romdata[96] = 16'h022b;
romdata[97] = 16'h0231;
romdata[98] = 16'h0238;
romdata[99] = 16'h023e;
    end
    always @(posedge clk_use) begin
	 if(sample_req) begin
		last_samp<= romdata[addr];
	   if (addr ==99)
			addr<=0;
		else
         addr <= addr + 1'b1;
    end
end

endmodule
