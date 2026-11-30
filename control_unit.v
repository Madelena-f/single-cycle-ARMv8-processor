`timescale 1ns / 1ps

//R-type
`define opcode_AND_r 11'b10001010000
`define opcode_ADD_r 11'b10001011000
`define opcode_ORR_r 11'b10101010000
`define opcode_SUB_r 11'b11001011000

//I-type
`define opcode_ADD_i 11'b1001000100?
`define opcode_SUB_i 11'b1101000100?

//D-type
`define opcode_STUR 11'b11111000000
`define opcode_LDUR 11'b11111000010
                    
//B-type
`define opcode_B 11'b000101?????

//CB-type
`define opcode_CBZ 11'b10110100???

`define AND 4'b0000
`define OR 4'b0001
`define ADD 4'b0010
`define SUB 4'b0110
`define PASS_B 4'b0111


module control_unit (
    input [10:0] opcode,
    output reg [3:0] alu_op,
    output reg [3:0] sign_op,
    output reg register_2,
    output reg unconditional_branch,
    output reg branch,
    output reg memory_read,
    output reg memory_to_register,
    output reg memory_write,
    output reg alu_src,
    output reg register_write
);

    always @(*) begin
        alu_op = 4'b0000;
        sign_op = 4'b0000;
        register_2 = 1'b0;
        unconditional_branch = 1'b0;
        branch = 1'b0;
        memory_read = 1'b0;
        memory_to_register = 1'b0;
        memory_write = 1'b0;
        alu_src = 1'b0;
        register_write = 1'b0;

        casez (opcode)
            
            `opcode_AND_r: begin
                alu_op = `AND;
                register_2 = 1'b0;
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b0;
                register_write = 1'b1;
            end

            `opcode_ADD_r: begin
                alu_op = `ADD;
                register_2 = 1'b0;
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b0;
                register_write = 1'b1;
            end

            `opcode_ORR_r: begin
                alu_op = `OR;
                register_2 = 1'b0;
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b0;
                register_write = 1'b1;
            end

            `opcode_SUB_r: begin
                alu_op = `SUB;
                register_2 = 1'b0;
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b0;
                register_write = 1'b1;
            end

            `opcode_ADD_i: begin
                alu_op = `ADD;
                sign_op = 4'b0000; //I-type
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b1;
                register_write = 1'b1;
            end

            `opcode_SUB_i: begin
                alu_op = `SUB;
                sign_op = 4'b0000; //I-type
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_to_register = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b1;
                register_write = 1'b1;
            end

            `opcode_STUR: begin
                alu_op = `ADD;
                sign_op = 4'b0001; //D-type
                register_2 = 1'b1;
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b0;
                memory_write = 1'b1;
                alu_src = 1'b1;
                register_write = 1'b0;
                
            end

            `opcode_LDUR: begin
                alu_op = `ADD;
                sign_op = 4'b0001; //D-type
                unconditional_branch = 1'b0;
                branch = 1'b0;
                memory_read = 1'b1;
                memory_to_register = 1'b1;
                memory_write = 1'b0;
                alu_src = 1'b1;
                register_write = 1'b1;
            end

            `opcode_B: begin
                sign_op = 4'b0011; //B-type
                unconditional_branch = 1'b1;
                memory_read = 1'b0;
                memory_write = 1'b0;
                register_write = 1'b0;
            end

            `opcode_CBZ: begin
                alu_op = `PASS_B;
                sign_op = 4'b0010; //CB-Types
                register_2 = 1'b1;
                unconditional_branch = 1'b0;
                branch = 1'b1;
                memory_read = 1'b0;
                memory_write = 1'b0;
                alu_src = 1'b0;
                register_write = 1'b0;
            end

            default: begin
                //no case statement keep the set zero values
            end
        endcase
    end
    
endmodule