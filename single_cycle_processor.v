`timescale 1ns / 1ps

module single_cycle_processor(
    input reset,
    input clk,
    input [63:0] start_address,
    output reg [63:0] current_address,
    output [63:0] memory_output

);

    //Instruction Memory
    wire [63:0] next_address;
    wire [31:0] instruction;

    //control Unit
    wire [3:0] c_alu_op;
    wire [3:0] c_sign_op;
    wire c_register_2;
    wire c_unconditional_branch;
    wire c_branch;
    wire c_memory_read;
    wire c_memory_to_register;
    wire c_memory_write;
    wire c_alu_src;
    wire c_register_write;

    //Register Unit
    wire [4:0] read_register_1;
    wire [4:0] read_register_2;
    wire [4:0] write_register;
    wire [63:0] write_data;
    wire [63:0] read_data_1;
    wire [63:0] read_data_2;

    //Sign Extender
    wire [63:0] sign_extended_value;

    //ALU
    wire [63:0] alu_input_B;
    wire [63:0] alu_result;
    wire alu_zero;

    //Data Memory
    wire [63:0] read_data_memory;
    wire [63:0] memory_to_register;

    always @(posedge clk or posedge reset) begin
        if (reset)
            current_address <= start_address;
        else
            current_address <= next_address;
    end

    instruction_memory i_memory (
        .address(current_address),
        .output_data(instruction)
    );

    control_unit control(
        .opcode(instruction[31:21]),
        .alu_op(c_alu_op),
        .sign_op(c_sign_op),
        .register_2(c_register_2),
        .unconditional_branch(c_unconditional_branch),
        .branch(c_branch),
        .memory_read(c_memory_read),
        .memory_to_register(c_memory_to_register),
        .memory_write(c_memory_write),
        .alu_src(c_alu_src),
        .register_write(c_register_write)
    );

    assign read_register_2 = (c_register_2) ? instruction[4:0] : instruction[20:16];
    
    register_unit registers(
        .clk(clk),
        .write_control(c_register_write),
        .read_register_1(instruction[9:5]),
        .read_register_2(read_register_2),
        .write_register(instruction[4:0]),
        .write_data(memory_output),
        .read_data_1(read_data_1),
        .read_data_2(read_data_2)
    );

    sign_extender sign_extender(
        .input_value(instruction[25:0]),
        .sign_control(c_sign_op),
        .output_value(sign_extended_value)
    );

    assign alu_input_B = (c_alu_src) ? sign_extended_value : read_data_2;

    alu alu(
        .alu_control(c_alu_op),
        .input_A(read_data_1),
        .input_B(alu_input_B),
        .alu_result(alu_result),
        .zero(alu_zero)
    );

    data_memory data_memory(
        .clk(clk),
        .memory_read_control(c_memory_read),
        .memory_write_control(c_memory_write),
        .address(alu_result),
        .write_data(read_data_2),
        .read_data(read_data_memory)
    );

    assign write_data = (c_memory_to_register) ? read_data_memory : alu_result;
    assign memory_output = write_data;

    next_pc next_pc(
        .branch_control(c_branch),
        .unconditional_branch_control(c_unconditional_branch),
        .zero(alu_zero),
        .current_address(current_address),
        .branch_offset(sign_extended_value),
        .next_address(next_address)
    );


endmodule