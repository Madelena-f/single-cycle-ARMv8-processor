`timescale 1ns / 1ps

module register_unit(
    input clk,
    input write_control,
    input [4:0] read_register_1,
    input [4:0] read_register_2,
    input [4:0] write_register,
    input [63:0] write_data,
    output [63:0] read_data_1,
    output [63:0] read_data_2
);

    reg [63:0] registers [0:30];
    reg [63:0] read_1, read_2;

    always @(*) begin
        read_1 = (read_register_1 == 5'd31) ? 64'd0 : registers[read_register_1];
        read_2 = (read_register_2 == 5'd31) ? 64'd0 : registers[read_register_2];
    end

    assign read_data_1 = read_1;
    assign read_data_2 = read_2;

    always @(posedge clk) begin
        if(write_control && write_register != 5'd31)
            registers[write_register] <= write_data;
    end

endmodule