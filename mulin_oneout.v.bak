module mulin_oneout (
    input  [2:0]  sig_mode,
    input  [15:0] square,
    input  [15:0] triangle,
    input  [15:0] sine,
    input  [15:0] sawtooth,
	 input  [15:0] ECG,
    output [15:0] sig_out
);
reg [15:0] data;
assign sig_out =data;
always@(*) begin 
case(sig_mode) 
3'b000:  data <=square;	
3'b001:  data <=triangle;
3'b010:  data <=sawtooth;
3'b011:  data <=sine;
3'b100:  data <=ECG;
default: data <=0 ;
endcase
end

endmodule
