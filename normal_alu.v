module alu_normal(
    input [7:0] A, B,
    input [3:0] opcode,
    input clk,
    output reg [7:0] result,
    output reg zero_flag,
    output reg carry_flag
);

always @(posedge clk) begin
    case(opcode)
        4'b0000: {carry_flag, result} = A + B;
        4'b0001: {carry_flag, result} = A - B;
        4'b0010: result = A + 1;
        4'b0011: result = A - 1;
        4'b0100: result = A * B;
        4'b1000: result = A & B;
        4'b1001: result = A | B;
        4'b1010: result = A ^ B;
        4'b1011: result = ~(A ^ B);
        4'b1100: result = ~A;
        4'b1101: result = ~(A & B);
        4'b1110: result = ~(A | B);
        4'b1111: result = A >> 1;
        default: result = 8'b0;
    endcase
    zero_flag = (result == 8'b0);
end
endmodule