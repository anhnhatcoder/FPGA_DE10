module amp_mode(

input [2:0] amp_set,
input [15:0] data_in,
output [23:0] data_out


);


reg [23:0]proc_sig;
reg [23:0] hold;
assign data_out=proc_sig;

always@(*) begin
	case(amp_set)
	3'd0 : proc_sig<= {data_in[15],7'd0,data_in[14:0],1'd0};
	3'd1 : proc_sig<= {data_in[15],6'd0,data_in[14:0],2'd0};
	3'd2 : proc_sig<= {data_in[15],5'd0,data_in[14:0],3'd0};
	3'd3 : proc_sig<= {data_in[15],4'd0,data_in[14:0],4'd0};
	3'd4 : proc_sig<= {data_in[15],3'd0,data_in[14:0],5'd0};
	3'd5 : proc_sig<= {data_in[15],2'd0,data_in[14:0],6'd0};
	3'd6 : proc_sig<= {data_in[15],1'd0,data_in[14:0],7'd0};
	3'd7 : proc_sig<= {data_in[15],data_in[14:0],8'd0};
endcase
	
end
endmodule