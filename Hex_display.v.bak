module Hex_display (
input [1:0]name_val,
input [2:0]amp_hex,
input [3:0] freq_hex2,
input [3:0] freq_hex1,
input [3:0] freq_hex0,
output [6:0]out_hex5,
output [6:0]out_hex4,
output [6:0]out_hex3,
output [6:0]out_hex2,
output [6:0]out_hex1,
output [6:0]out_hex0
);
function [6:0] seg7;
        input [3:0] val;
        case (val)
            4'd0: seg7 = 7'h40; // 0
            4'd1: seg7 = 7'h79; // 1
            4'd2: seg7 = 7'h24; // 2
            4'd3: seg7 = 7'h30; // 3
            4'd4: seg7 = 7'h19; // 4
            4'd5: seg7 = 7'h12; // 5
            4'd6: seg7 = 7'h02; // 6
            4'd7: seg7 = 7'h78; // 7
            4'd8: seg7 = 7'h00; // 8
            4'd9: seg7 = 7'h10; // 9
            default: seg7 = 7'h7F; // blank/off
        endcase
    endfunction
	 
    // --- assign segments ---
    assign out_hex5 = (name_val ==2'b01)? 7'h78 :7'h12; // ?T:S
    assign out_hex4 = (name_val ==2'b00)? 7'h18 : // q/r/A/I 
							 (name_val ==2'b01)? 7'h2F : 
							 (name_val ==2'b10)? 7'h08 :7'h79;
    assign out_hex3 = seg7(amp_hex);
    assign out_hex2 = seg7(freq_hex2);
    assign out_hex1 = seg7(freq_hex1);
    assign out_hex0 = seg7(freq_hex0);
endmodule
