`timescale 1ns/1ps

`define I_type 4'b0000
`define D_type 4'b0001
`define CB_type 4'b0010
`define B_type 4'b0011


module sign_extender (
    input [25:0] input_value,
    input [3:0] sign_control,
    output reg [63:0] output_value
);

    always @(*) begin
        case (sign_control)
            `I_type: output_value = {52'b0, input_value[21:10]};
            `D_type: output_value = {{55{input_value[20]}}, input_value[20:12]};
            `CB_type: output_value = {{45{input_value[23]}}, input_value[23:5]};
            `B_type: output_value = {{38{input_value[25]}}, input_value[25:0]};
            default: output_value = 64'b0;
        endcase
    end

endmodule