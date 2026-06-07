module top_wave(
   
    input clk,              
    input rst_n,            
    
    
    input [2:0] wave_mode, 
    input [2:0] ampli_lvl,  
    input [1:0] freq_sel,   
    input noise_sel,        
    input [9:9] SW,         
    input [1:0] duty_sel,   

  
    output [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0,
    output [3:0] LED,       
    output audio_clk,       
    output main_clk,        
    output [23:0] data_out,
    output [23:0] data_out_si,
    output done_flag,

   
    inout  AUD_ADCLRCK,    
    input  AUD_ADCDAT,      
    inout  AUD_DACLRCK,     
    output AUD_DACDAT,    
    output AUD_XCK,        
    inout  AUD_BCLK,        
    output AUD_I2C_SCLK,    
    inout  AUD_I2C_SDAT    
);


    wire [15:0] d_sq, d_tr, d_sa, d_si, d_ec, d_no;
    wire [23:0] a_input, mux_to_piso;
    wire [7:0]  vol_out;
    wire [3:0]  f_hex_val[2:0];
    wire [1:0]  s_req, s_end;
    wire        adj_clk_bus;

  
    assign done_flag = s_req[0];
    assign data_out  = mux_to_piso;
    assign data_out_si = {d_si, 8'd0};

  
    clk_div clk_inst(
        .clk_50(clk),
        .rst(rst_n),
        .freq_adj(freq_sel),
        .clk_out(adj_clk_bus),
        .hex2(f_hex_val[2]), .hex1(f_hex_val[1]), .hex0(f_hex_val[0]),
        .audio_clk(audio_clk),
        .main_clk(main_clk)
    );
    assign AUD_XCK = audio_clk;


    square_wave   sq_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_sq), .duty_sel(duty_sel));
    triangle_wave tr_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_tr));
    sawtooth_wave sa_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_sa));
    sine_wave     si_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_si));
    ecg_wave      ec_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_ec));
    noise_wave    no_module (.clk_use(adj_clk_bus), .sample_req(s_req[0]), .sig_out(d_no));

   
    mulin_oneout mixer_inst(
        .clk_in(clk),
        .noise_sel(noise_sel),       
        .noise_gain_sw(noise_sel),   
        .bit_mode_sw(SW[9]),         
        .amp_val(ampli_lvl),        
        .sig_mode(wave_mode),       
        .noise_in(d_no),
        .square(d_sq), .triangle(d_tr), .sine(d_si),
        .sawtooth(d_sa), .ECG(d_ec),
        .MIC_IN(a_input),
        .sig_out(mux_to_piso),
        .volume(vol_out)
    );

   
    Hex_display hex_inst(
        .name_val(wave_mode),
        .amp_hex(ampli_lvl),
        .freq_hex2(f_hex_val[2]), .freq_hex1(f_hex_val[1]), .freq_hex0(f_hex_val[0]),
        .noise_sel(noise_sel),      
        .out_hex5(HEX5), .out_hex4(HEX4), .out_hex3(HEX3),
        .out_hex2(HEX2), .out_hex1(HEX1), .out_hex0(HEX0)
    );

   
    piso_converter piso_inst(
        .clk(audio_clk),
        .reset(~rst_n),
        .sample_end(s_end),
        .sample_req(s_req),
        .audio_output(mux_to_piso),
        .audio_input(a_input),
        .channel_sel(2'b11),        
        .AUD_ADCLRCK(AUD_ADCLRCK), .AUD_ADCDAT(AUD_ADCDAT),
        .AUD_DACLRCK(AUD_DACLRCK), .AUD_DACDAT(AUD_DACDAT),
        .AUD_BCLK(AUD_BCLK)
    );

  
    i2c_config i2c_inst(
        .clk(main_clk),
        .reset(~rst_n),
        .i2c_sclk(AUD_I2C_SCLK),
        .i2c_sdat(AUD_I2C_SDAT),
        .volume(vol_out),
        .status(LED)               
    );

endmodule