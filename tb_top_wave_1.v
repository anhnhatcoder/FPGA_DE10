`timescale 1ns/1ps

module tb_top_wave_1;


    reg clk;
    reg rst_n;
    reg [2:0] wave_mode;
    reg [2:0] ampli_lvl;
    reg [1:0] freq_sel;
    reg noise_sel;

    wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;
    wire [23:0] data_out;
    wire [23:0] data_out_si;
    wire [3:0] LED;
    wire main_clk;
    wire audio_clk;
    wire done_flag;


    wire AUD_ADCLRCK;
    reg  AUD_ADCDAT;
    wire AUD_DACLRCK;
    wire AUD_DACDAT;
    wire AUD_XCK;
    wire AUD_BCLK;
    wire AUD_I2C_SCLK;
    wire AUD_I2C_SDAT;


    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

 
    top_wave dut (
        .clk(clk),
        .rst_n(rst_n),
        .wave_mode(wave_mode),
        .ampli_lvl(ampli_lvl),
        .freq_sel(freq_sel),
        .noise_sel(noise_sel),
        .HEX5(HEX5),
        .HEX4(HEX4),
        .HEX3(HEX3),
        .HEX2(HEX2),
        .HEX1(HEX1),
        .HEX0(HEX0),
        .data_out(data_out),
        .data_out_si(data_out_si),
        .AUD_ADCLRCK(AUD_ADCLRCK),
        .AUD_ADCDAT(AUD_ADCDAT),
        .AUD_DACLRCK(AUD_DACLRCK),
        .AUD_DACDAT(AUD_DACDAT),
        .AUD_XCK(AUD_XCK),
        .AUD_BCLK(AUD_BCLK),
        .AUD_I2C_SCLK(AUD_I2C_SCLK),
        .AUD_I2C_SDAT(AUD_I2C_SDAT),
        .LED(LED),
        .main_clk(main_clk),
        .audio_clk(audio_clk),
        .done_flag(done_flag)
    );


    initial begin
        
        rst_n = 0;
        wave_mode = 3'b001;
        ampli_lvl = 3'b000; 
        freq_sel  = 2'b01; 
        noise_sel = 0;
        AUD_ADCDAT = 1;

       
        #100;
        rst_n = 1;

        
        #2000000;

        
        #20000;

      
	freq_sel=2'b10;
        #20000;

    
        #200000;

    
     
        #200000;

      
        #1000000;

      
        $display("Simulation finished.");
        $stop;
    end

  
    initial begin
        $display("time\t wave_mode\t ampli_lvl\t noise_selt data_out\t_data_out_si");
        $monitor("%0t\t %b\t %b\t %b\t %h\t %h", $time, wave_mode, ampli_lvl, noise_sel, data_out,data_out_si);
    end

endmodule
