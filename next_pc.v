`timescale 1ns / 1ps

module next_pc (
    input branch_control,
    input unconditional_branch_control,
    input zero,
    input [63:0] current_address,
    input [63:0] branch_offset,
    output reg [63:0] next_address
);

    always @(*) begin
        if (unconditional_branch_control || (branch_control && zero))
            next_address = current_address + (branch_offset << 2);
        else
            next_address = current_address + 4;
    end

endmodule