module clk_div(
input clk_50,
input rst,
input [1:0] freq_adj,
//output reg clk_i2c,
output reg clk_out,
output [3:0]hex2,
output [3:0]hex1,
output [3:0]hex0,
output audio_clk,
output main_clk

);
localparam def_freq=26'd5_000;
localparam sys_freq=26'd 50_000_000;
reg [6:0] freq_led [2:0];
reg [25:0] clk_counter;
reg [25:0] counter;
reg [10:0] clk_push=11'd0;

assign audio_clk    = clk_push[1];   // ≈ 12.5 MHz
assign main_clk= clk_push[10]; // ≈ 48 kHz
always@(posedge clk_50)begin
		clk_push <= clk_push + 1'b1;
		end

always@(posedge clk_50 or negedge rst) begin
if(!rst) begin
	clk_counter <= def_freq;
	counter<=0;
	clk_out<=0;
	end
else begin
	if (counter>= clk_counter)begin 
		counter<=0;
		clk_out<=~clk_out;
		end
	else begin
	/*
		clk_counter <= freq_adj[1]? clk_counter: (freq_adj[1]? clk_counter:  -100); // adjust frequency by 100 Hz
		clk_counter <= freq_adj[0]? clk_counter: (freq_adj[0]? clk_counter: clk_counter +100);*/
	case(freq_adj) 
	 2'b00 : clk_counter =32'd500;
	 2'b01 : clk_counter =32'd250;
	 2'b10 : clk_counter =32'd100;
	 2'b11 : clk_counter =32'd50;
	endcase
		counter <= counter -1;
		end
	end
end
assign hex2=(sys_freq/clk_counter)/1_000_000;
assign hex1=(sys_freq/clk_counter)/100_000-hex2*10;
assign hex0=(sys_freq/clk_counter)/10_000-hex1*10-hex2*100;
endmodule
	
	
	

