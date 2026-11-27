module 
register_file(
	input wire clk,

	//Write port
	input wire write_enable,
	input wire [4:0] write_address,
	input wire[31:0] write_data,
	
	//Read port
	input wire [4:0] read_address1,
	input wire[4:0] read_address2,
	output wire[31:0] read_data1,
	output wire[31:0] read_data2
);

// 32 registers with each 32 bit wide
reg [31:0] registers [0:31];

//synchronous write
always @(posedge clk) begin
	if(write_enable && write_address!=5'd0)
		registers[write_address]<=write_data;
end

//combinational reads
assign read_data1=(read_address1==5'd0)?32'd0:registers[read_address1];

assign read_data2=(read_address2==5'd0)?32'd0:registers[read_address2];
endmodule
