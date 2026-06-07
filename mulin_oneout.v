module mulin_oneout (
    input           clk_in,
    input           noise_sel,      
    input           start_flag,     
    input           audio_flag,     
    input           noise_gain_sw,  
    input           bit_mode_sw,    
    input  [2:0]    amp_val,
    input  [2:0]    sig_mode,
    input  [15:0]   noise_in,
    input  [15:0]   square, triangle, sine, sawtooth, ECG,
    input  [23:0]   MIC_IN,
    output [23:0]   sig_out,
    output reg [7:0] volume
);
    reg [15:0] data;
    reg [15:0] noise_processed;
    reg [15:0] mixed_16bit;
	 reg signed [15:0] scaled_data;
    localparam vol_var = 8'h79;

    
    always @(*) begin 
        case(sig_mode) 
            3'b000:  data = square;    
            3'b001:  data = triangle;
            3'b010:  data = sawtooth;
            3'b011:  data = sine;
            3'b100:  data = ECG;
            3'b101:  data = MIC_IN[23:8]; 
            default: data = 16'd0;
        endcase
        volume = {vol_var[7:3], amp_val, vol_var[0]};
    end

always @(*) begin
        if (amp_val == 3'b000)
            scaled_data = 16'd0; 
        else
           
            scaled_data = ($signed(data) * $signed({1'b0, amp_val})) >>> 3;
    end

    
    always @(*) begin
        if (noise_gain_sw)
            noise_processed = noise_in << 2; 
        else
            noise_processed = noise_in;
    end

    
    always @(*) begin
        if (noise_sel)
         
            mixed_16bit = noise_in[15] ? (scaled_data - noise_processed) : (data + noise_processed);
        else
            mixed_16bit = scaled_data;
    end

    
    wire [23:0] final_24bit = (sig_mode == 3'b101) ? MIC_IN : {mixed_16bit, 8'd0};
    
    assign sig_out = (bit_mode_sw) ? final_24bit : {final_24bit[23:8], 8'h00};

endmodule