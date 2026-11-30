`timescale 1ns/1ps

`define AND 4'b0000
`define OR 4'b0001
`define ADD 4'b0010
`define SUB 4'b0110
`define PASS_B 4'b0111

module alu (
    input [3:0] alu_control,
    input [63:0] input_A, 
    input [63:0] input_B, 
    output reg [63:0] alu_result,
    output zero
);

    always @(*) begin
        case (alu_control)
            `AND: alu_result = input_A & input_B;
            `OR: alu_result = input_A | input_B;
            `ADD: alu_result = input_A + input_B;
            `SUB: alu_result = input_A - input_B;
            `PASS_B: alu_result = input_B;
            default: alu_result = 64'b0;
        endcase
    end

    //set zero has true (1) if alu result is 0
    assign zero = (alu_result == 64'b0); 

endmodule