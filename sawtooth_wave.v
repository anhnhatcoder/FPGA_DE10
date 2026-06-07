module sawtooth_wave(
    input  wire clk_use,
	 input sample_req,
    output [15:0] sig_out
);
(* ramstyle = "M10K" *)reg [15:0] romdata [0:99];
reg [15:0] last_samp;
	 reg [6:0] addr=0;
assign sig_out = last_samp;

initial begin
romdata[ 0] = 16'h8000;
    romdata[ 1] = 16'h828F;
    romdata[ 2] = 16'h851F;
    romdata[ 3] = 16'h87AE;
    romdata[ 4] = 16'h8A3D;
    romdata[ 5] = 16'h8CCD;
    romdata[ 6] = 16'h8F5C;
    romdata[ 7] = 16'h91EB;
    romdata[ 8] = 16'h947B;
    romdata[ 9] = 16'h970A;
    romdata[10] = 16'h999A;
    romdata[11] = 16'h9C29;
    romdata[12] = 16'h9EB8;
    romdata[13] = 16'hA148;
    romdata[14] = 16'hA3D7;
    romdata[15] = 16'hA666;
    romdata[16] = 16'hA8F6;
    romdata[17] = 16'hAB85;
    romdata[18] = 16'hAE14;
    romdata[19] = 16'hB0A4;
    romdata[20] = 16'hB333;
    romdata[21] = 16'hB5C2;
    romdata[22] = 16'hB852;
    romdata[23] = 16'hBAE1;
    romdata[24] = 16'hBD70;
    romdata[25] = 16'hC000;
    romdata[26] = 16'hC28F;
    romdata[27] = 16'hC51E;
    romdata[28] = 16'hC7AE;
    romdata[29] = 16'hCA3D;
    romdata[30] = 16'hCCCC;
    romdata[31] = 16'hCF5C;
    romdata[32] = 16'hD1EB;
    romdata[33] = 16'hD47B;
    romdata[34] = 16'hD70A;
    romdata[35] = 16'hD999;
    romdata[36] = 16'hDC29;
    romdata[37] = 16'hDEB8;
    romdata[38] = 16'hE147;
    romdata[39] = 16'hE3D7;
    romdata[40] = 16'hE666;
    romdata[41] = 16'hE8F5;
    romdata[42] = 16'hEB85;
    romdata[43] = 16'hEE14;
    romdata[44] = 16'hF0A3;
    romdata[45] = 16'hF333;
    romdata[46] = 16'hF5C2;
    romdata[47] = 16'hF851;
    romdata[48] = 16'hFAE1;
    romdata[49] = 16'hFD70;
    romdata[50] = 16'h0000;
    romdata[51] = 16'h028F;
    romdata[52] = 16'h051E;
    romdata[53] = 16'h07AE;
    romdata[54] = 16'h0A3D;
    romdata[55] = 16'h0CCC;
    romdata[56] = 16'h0F5C;
    romdata[57] = 16'h11EB;
    romdata[58] = 16'h147A;
    romdata[59] = 16'h170A;
    romdata[60] = 16'h1999;
    romdata[61] = 16'h1C28;
    romdata[62] = 16'h1EB8;
    romdata[63] = 16'h2147;
    romdata[64] = 16'h23D6;
    romdata[65] = 16'h2666;
    romdata[66] = 16'h28F5;
    romdata[67] = 16'h2B84;
    romdata[68] = 16'h2E14;
    romdata[69] = 16'h30A3;
    romdata[70] = 16'h3332;
    romdata[71] = 16'h35C2;
    romdata[72] = 16'h3851;
    romdata[73] = 16'h3AE1;
    romdata[74] = 16'h3D70;
    romdata[75] = 16'h3FFF;
    romdata[76] = 16'h428F;
    romdata[77] = 16'h451E;
    romdata[78] = 16'h47AD;
    romdata[79] = 16'h4A3D;
    romdata[80] = 16'h4CCC;
    romdata[81] = 16'h4F5B;
    romdata[82] = 16'h51EB;
    romdata[83] = 16'h547A;
    romdata[84] = 16'h5709;
    romdata[85] = 16'h5999;
    romdata[86] = 16'h5C28;
    romdata[87] = 16'h5EB7;
    romdata[88] = 16'h6147;
    romdata[89] = 16'h63D6;
    romdata[90] = 16'h6666;
    romdata[91] = 16'h68F5;
    romdata[92] = 16'h6B84;
    romdata[93] = 16'h6E14;
    romdata[94] = 16'h70A3;
    romdata[95] = 16'h7332;
    romdata[96] = 16'h75C2;
    romdata[97] = 16'h7851;
    romdata[98] = 16'h7AE0;
    romdata[99] = 16'h7D70;
end
     always @(posedge clk_use) begin
	 if(sample_req) begin
		last_samp<={romdata[addr]};
	   if (addr ==99)
			addr<=0;
		else
         addr <= addr + 1'b1;
    end
end
		  
endmodule
