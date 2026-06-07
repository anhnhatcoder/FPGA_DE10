module square_wave (
    input  wire       clk_use,
    input  wire       sample_req,    
    input  wire [1:0] duty_sel,
    output wire [15:0] sig_out
);

    reg [15:0] sq_sig;
    assign sig_out = sq_sig;
	 reg [15:0] sq_o;
    reg [1:0] pre_but = 2'b00;
    reg [2:0] duty_cnt = 3'd2;       
    reg [6:0] cycle = 7'd50;         
    reg [6:0] cnt = 7'd0;

    always @(posedge clk_use) begin
        if (duty_sel[1] & ~pre_but[1])
            duty_cnt <= duty_cnt + 1;
        else if (duty_sel[0] & ~pre_but[0])
            duty_cnt <= duty_cnt - 1;
        pre_but <= duty_sel;
        case (duty_cnt)
            3'd0: cycle <= 7'd0;
            3'd1: cycle <= 7'd25;
            3'd2: cycle <= 7'd50;
            3'd3: cycle <= 7'd75;
            3'd4: cycle <= 7'd100;
            default: cycle <= 7'd50;
        endcase
    end
    always @(posedge clk_use) begin
		  if(sample_req)begin 
				sq_o<= sq_sig;
				
        if (cnt < cycle)
            sq_sig <= 16'h7FFF;
        else
            sq_sig <= 16'h8FFF;
        if (cnt >= 7'd99)
            cnt <= 7'd0;
        else
            cnt <= cnt + 1;
    end
				end
endmodule