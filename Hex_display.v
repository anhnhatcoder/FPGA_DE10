module Hex_display (
    input [2:0] name_val,
    input [2:0] amp_hex,
    input [3:0] freq_hex2,
    input [3:0] freq_hex1,
    input [3:0] freq_hex0,
    input noise_sel,          
    output [6:0] out_hex5,
    output [6:0] out_hex4,
    output [6:0] out_hex3,
    output [6:0] out_hex2,
    output [6:0] out_hex1,
    output [6:0] out_hex0
);

  
    function [6:0] seg7;
        input [3:0] val;
        case (val)
            4'd0: seg7 = 7'h40; 
            4'd1: seg7 = 7'h79; 
            4'd2: seg7 = 7'h24; 
            4'd3: seg7 = 7'h30; 
            4'd4: seg7 = 7'h19; 
            4'd5: seg7 = 7'h12; 
            4'd6: seg7 = 7'h02; 
            4'd7: seg7 = 7'h78; 
            4'd8: seg7 = 7'h00; 
            4'd9: seg7 = 7'h10; 
            default: seg7 = 7'h7F; 
        endcase
    endfunction

    
    assign out_hex5 = (noise_sel) ? 7'h2B : 
                      (name_val == 3'b001) ? 7'h78 : 
                      (name_val == 3'b100) ? 7'h46 : 7'h12; 

    
    assign out_hex4 = (noise_sel) ? 7'h23 : 
                      (name_val == 3'b000) ? 7'h18 : 
                      (name_val == 3'b001) ? 7'h2F : 
                      (name_val == 3'b010) ? 7'h08 : 
                      (name_val == 3'b100) ? 7'h06 : 7'h79; 

    assign out_hex3 = seg7(amp_hex);
    assign out_hex2 = seg7(freq_hex2);
    assign out_hex1 = seg7(freq_hex1);
    assign out_hex0 = seg7(freq_hex0);

endmodule
