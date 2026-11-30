`timescale 1ns / 1ps

`define half_clock_period 60
`define clock_period `half_clock_period*2

module processor_test_bench;
    initial begin
        $dumpfile("processor_test_bench.vcd");
        $dumpvars;
    end

    //Inputs for Unit Under Test (UUT)
    reg reset;
    reg clk;
    reg [63:0] start_address;  
    
    //Outputs for Unit Under Test (UUT)
    wire [63:0] current_address;
    wire [63:0] memory_output;

    //Testing
    reg [7:0] test_passed;
    reg [15:0] watchdog; //timer for infinite loops

    //Unit Under Test (UUT)
    single_cycle_processor uut (
        .reset(reset),
        .clk(clk),
        .start_address(start_address),
        .current_address(current_address),
        .memory_output(memory_output)
    );


    //helper task for testing
    task test;
        input [63:0] expected_value;
        input [63:0] actual_value;
        input [7:0] test_number;
        inout [7:0] test_passed;

        if (expected_value === actual_value) begin
            $display("Test %d passed", test_number);
            test_passed = test_passed + 1;
        end else begin
            $display("Test %d failed: expected 0x%h, got 0x%h", test_number, expected_value, actual_value);
        end
    endtask

    task all_tests;
        input [7:0] test_passed;
        input [7:0] total_tests;

        if (test_passed == total_tests) begin
            $display("All tests passed");
        end else begin
            $display("%d of %d tests passed", test_passed, total_tests);
        end
    endtask

    //tests
    initial begin
        //initialize inputs
        reset = 1;
        clk = 0;
        start_address = 0;
        test_passed = 0;
        watchdog = 0;

        //release reset after a few cycles
        #(`clock_period * 2);
        reset = 0;

        //check results of test program 1
        while (current_address < 64'h30) begin
            @(posedge clk);
            @(negedge clk);
            $display("Current Address: %h", current_address);
        end
        test(64'hF, memory_output, 1, test_passed);
        all_tests(test_passed, 1);
    end

    //display values used for debugging
    /*
   always @(posedge CLK) begin
        if (!Reset) begin
            $display("Time=%0t ns | PC=%h | X12=%0d | X13=%0d | ALU_Result=%h| register_write=%0d | write_data=%h | ALU_zero=%0d | write_register=%h", 
                 $time, 
                 uut.current_address,               // Path to PC in your processor
                 uut.registers.registers[12],                   // Path to register X12 (adjust 'rf.regs' to match your register file array name)
                 uut.registers.registers[13],                   // Path to register X13
                 uut.alu_result,
                 uut.c_register_write,
                 uut.write_data,
                 uut.alu_zero,
                 uut.write_register);                   // Path to ALU result
        end
    end
    */

    //Clock Generation
    initial begin
        clk = 0;
        forever #(`half_clock_period) clk = ~clk;
        forever #(`half_clock_period) clk = ~clk;
        watchdog = watchdog + 1;
    end

    //kill if the processor gets stuck in an infinite loop
    always @(*) begin
        if (watchdog == 16'hFF) begin
            $display("Watchdog timer expired. Processor may be stuck in an infinite loop.");
            $finish;
        end
    end

endmodule