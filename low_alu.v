module alu_lowpower(
    input [7:0] A, B,
    input [3:0] opcode,
    input clk,
    input enable,
    output reg [7:0] result,
    output reg zero_flag,
    output reg carry_flag
);

// Clock Gating — Power Technique 1
wire gated_clk;
assign gated_clk = clk & enable;

// Operand Isolation — Power Technique 2
reg [7:0] A_iso, B_iso;
always @(*) begin
    if(enable) begin
        A_iso = A;
        B_iso = B;
    end else begin
        A_iso = 8'b0;
        B_iso = 8'b0;
    end
end

// ALU Operations
always @(posedge gated_clk) begin
    case(opcode)
        4'b0000: {carry_flag, result} = A_iso + B_iso;
        4'b0001: {carry_flag, result} = A_iso - B_iso;
        4'b0010: result = A_iso + 1;
        4'b0011: result = A_iso - 1;
        4'b0100: result = A_iso * B_iso;
        4'b1000: result = A_iso & B_iso;
        4'b1001: result = A_iso | B_iso;
        4'b1010: result = A_iso ^ B_iso;
        4'b1011: result = ~(A_iso ^ B_iso);
        4'b1100: result = ~A_iso;
        4'b1101: result = ~(A_iso & B_iso);
        4'b1110: result = ~(A_iso | B_iso);
        4'b1111: result = A_iso >> 1;
        default: result = 8'b0;
    endcase
    zero_flag = (result == 8'b0);
end

endmodule