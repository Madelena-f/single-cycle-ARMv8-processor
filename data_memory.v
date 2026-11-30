`timescale 1ns/1ps

`define size 1024

module data_memory(
    input clk,
    input memory_read_control,
    input memory_write_control,
    input [63:0] address,
    input [63:0] write_data,
    output reg [63:0] read_data
);

    reg [7:0] memory[`size-1:0];


    task initial_memory;
        input [63:0] i_address;
        input [63:0] i_data;
        begin
            memory[i_address] = i_data[63:56];
            memory[i_address + 1] = i_data[55:48];
            memory[i_address + 2] = i_data[47:40];
            memory[i_address + 3] = i_data[39:32];
            memory[i_address + 4] = i_data[31:24];
            memory[i_address + 5] = i_data[23:16];
            memory[i_address + 6] = i_data[15:8];
            memory[i_address + 7] = i_data[7:0];
        end 
    endtask

    
    initial
        begin
        //preset data for test program 1
        //Credit: to Texas A&M University ECEN 350 Processor Test Functions
        initial_memory( 64'h0,  64'h1);  //Counter variable
        initial_memory( 64'h8,  64'ha);  //Part of mask
        initial_memory( 64'h10, 64'h5);  //Other part of mask
        initial_memory( 64'h18, 64'h0ffbea7deadbeeff); //big constant
        initial_memory( 64'h20, 64'h0); //clearing space

        end


    always @(*) begin
        if (memory_read_control) begin
            read_data[63:56] = memory[address];
            read_data[55:48] = memory[address + 1];
            read_data[47:40] = memory[address + 2];
            read_data[39:32] = memory[address + 3];
            read_data[31:24] = memory[address + 4];
            read_data[23:16] = memory[address + 5];
            read_data[15:8] = memory[address + 6];
            read_data[7:0] = memory[address + 7];
        end
        
    end

    always @(negedge clk) begin
        if (memory_write_control) begin
            memory[address] = write_data[63:56];
            memory[address + 1] = write_data[55:48];
            memory[address + 2] = write_data[47:40];
            memory[address + 3] = write_data[39:32];
            memory[address + 4] = write_data[31:24];
            memory[address + 5] = write_data[23:16];
            memory[address + 6] = write_data[15:8];
            memory[address + 7] = write_data[7:0];
            $display("Writing Address:%h Data:%h",address, write_data);
        end
    end

endmodule