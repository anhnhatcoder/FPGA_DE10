module clk_div(
    input clk_50,
    input rst,
    input [1:0] freq_adj,
    output clk_out,
    output [3:0] hex2, hex1, hex0,
    output audio_clk,
    output main_clk
);
    localparam def_freq = 26'd5_000;
    localparam sys_freq = 26'd50_000_000;
    
    reg [25:0] clk_counter_reg;
    reg [25:0] counter;
    reg [10:0] clk_push = 11'd0;
    reg tmp_clk;

    assign clk_out = tmp_clk;
    assign audio_clk = clk_push[1]; 
    assign main_clk  = clk_push[9]; 

    always @(posedge clk_50) begin
        clk_push <= clk_push + 1'b1;
    end

    
    always @(*) begin
        case(freq_adj) 
            2'b00 : clk_counter_reg = 26'd500;
            2'b01 : clk_counter_reg = 26'd250;
            2'b10 : clk_counter_reg = 26'd100;
            2'b11 : clk_counter_reg = 26'd50;
            default: clk_counter_reg = def_freq;
        endcase
    end

    always @(posedge clk_50 or negedge rst) begin
        if (!rst) begin
            counter <= 0;
            tmp_clk <= 0;
        end else begin
            if (counter >= clk_counter_reg) begin 
                counter <= 0;
                tmp_clk <= ~tmp_clk;
            end else begin
                counter <= counter + 1'b1;
            end
        end
    end

    
    wire [25:0] freq_val = (sys_freq / (clk_counter_reg * 2));
    assign hex2 = (freq_val / 100) % 10;
    assign hex1 = (freq_val / 10) % 10;
    assign hex0 = (freq_val % 10);

endmodule