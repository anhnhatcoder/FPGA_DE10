module triangle_wave(
    input  wire clk_use,
	 input sample_req,
    output [15:0] sig_out
);


(* ramstyle = "M10K" *)reg [15:0] romdata [0:99];
reg [15:0] last_samp;
assign sig_out = last_samp;

initial begin
    romdata[ 0] = 16'h8000;
    romdata[ 1] = 16'h851F;
    romdata[ 2] = 16'h8A3D;
    romdata[ 3] = 16'h8F5C;
    romdata[ 4] = 16'h947B;
    romdata[ 5] = 16'h999A;
    romdata[ 6] = 16'h9EB8;
    romdata[ 7] = 16'hA3D7;
    romdata[ 8] = 16'hA8F6;
    romdata[ 9] = 16'hAE14;
    romdata[10] = 16'hB333;
    romdata[11] = 16'hB852;
    romdata[12] = 16'hBD70;
    romdata[13] = 16'hC28F;
    romdata[14] = 16'hC7AE;
    romdata[15] = 16'hCCCC;
    romdata[16] = 16'hD1EB;
    romdata[17] = 16'hD70A;
    romdata[18] = 16'hDC29;
    romdata[19] = 16'hE147;
    romdata[20] = 16'hE666;
    romdata[21] = 16'hEB85;
    romdata[22] = 16'hF0A3;
    romdata[23] = 16'hF5C2;
    romdata[24] = 16'hFAE1;
    romdata[25] = 16'h0000;
    romdata[26] = 16'h051E;
    romdata[27] = 16'h0A3D;
    romdata[28] = 16'h0F5C;
    romdata[29] = 16'h147A;
    romdata[30] = 16'h1999;
    romdata[31] = 16'h1EB8;
    romdata[32] = 16'h23D6;
    romdata[33] = 16'h28F5;
    romdata[34] = 16'h2E14;
    romdata[35] = 16'h3332;
    romdata[36] = 16'h3851;
    romdata[37] = 16'h3D70;
    romdata[38] = 16'h428F;
    romdata[39] = 16'h47AD;
    romdata[40] = 16'h4CCC;
    romdata[41] = 16'h51EB;
    romdata[42] = 16'h5709;
    romdata[43] = 16'h5C28;
    romdata[44] = 16'h6147;
    romdata[45] = 16'h6666;
    romdata[46] = 16'h6B84;
    romdata[47] = 16'h70A3;
    romdata[48] = 16'h75C2;
    romdata[49] = 16'h7AE0;
    romdata[50] = 16'h7FFF;
    romdata[51] = 16'h7AE0;
    romdata[52] = 16'h75C2;
    romdata[53] = 16'h70A3;
    romdata[54] = 16'h6B84;
    romdata[55] = 16'h6666;
    romdata[56] = 16'h6147;
    romdata[57] = 16'h5C28;
    romdata[58] = 16'h5709;
    romdata[59] = 16'h51EB;
    romdata[60] = 16'h4CCC;
    romdata[61] = 16'h47AD;
    romdata[62] = 16'h428F;
    romdata[63] = 16'h3D70;
    romdata[64] = 16'h3851;
    romdata[65] = 16'h3332;
    romdata[66] = 16'h2E14;
    romdata[67] = 16'h28F5;
    romdata[68] = 16'h23D6;
    romdata[69] = 16'h1EB8;
    romdata[70] = 16'h1999;
    romdata[71] = 16'h147A;
    romdata[72] = 16'h0F5C;
    romdata[73] = 16'h0A3D;
    romdata[74] = 16'h051E;
    romdata[75] = 16'h0000;
    romdata[76] = 16'hFAE1;
    romdata[77] = 16'hF5C2;
    romdata[78] = 16'hF0A3;
    romdata[79] = 16'hEB85;
    romdata[80] = 16'hE666;
    romdata[81] = 16'hE147;
    romdata[82] = 16'hDC29;
    romdata[83] = 16'hD70A;
    romdata[84] = 16'hD1EB;
    romdata[85] = 16'hCCCC;
    romdata[86] = 16'hC7AE;
    romdata[87] = 16'hC28F;
    romdata[88] = 16'hBD70;
    romdata[89] = 16'hB852;
    romdata[90] = 16'hB333;
    romdata[91] = 16'hAE14;
    romdata[92] = 16'hA8F6;
    romdata[93] = 16'hA3D7;
    romdata[94] = 16'h9EB8;
    romdata[95] = 16'h999A;
    romdata[96] = 16'h947B;
    romdata[97] = 16'h8F5C;
    romdata[98] = 16'h8A3D;
    romdata[99] = 16'h851F;
end
reg [6:0] addr=0;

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
