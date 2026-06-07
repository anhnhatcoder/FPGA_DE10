module noise_wave(
    input wire clk_use,
    input sample_req,
    output [15:0] sig_out
);
    reg [7:0] data_rom [0:99];
    reg [15:0] last_samp;
    reg [6:0] addr = 0;
    
    assign sig_out = last_samp;

    initial begin
        
        data_rom[0] = 8'hD3; data_rom[1] = 8'h48; 
       
    end

    always @(posedge clk_use) begin
        if (sample_req) begin
            
            last_samp <= {data_rom[addr], 8'h00}; 
            if (addr == 99)
                addr <= 0;
            else
                addr <= addr + 1'b1;
        end
    end
endmodule