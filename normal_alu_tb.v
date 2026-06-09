module alu_normal_tb;

    // Inputs
    reg [7:0] A, B;
    reg [3:0] opcode;
    reg clk;

    // Outputs
    wire [7:0] result;
    wire zero_flag, carry_flag;

    // Instantiate Normal ALU
    alu_normal DUT(
        .A(A),
        .B(B),
        .opcode(opcode),
        .clk(clk),
        .result(result),
        .zero_flag(zero_flag),
        .carry_flag(carry_flag)
    );

    // Clock generation
    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        // ADD → 15 + 10 = 25
        A = 8'd15; B = 8'd10; opcode = 4'b0000; #20;
        $display("ADD:  %d + %d = %d", A, B, result);

        // SUB → 20 - 5 = 15
        A = 8'd20; B = 8'd5; opcode = 4'b0001; #20;
        $display("SUB:  %d - %d = %d", A, B, result);

        // INC → 7 + 1 = 8
        A = 8'd7; B = 8'd0; opcode = 4'b0010; #20;
        $display("INC:  %d + 1 = %d", A, result);

        // DEC → 9 - 1 = 8
        A = 8'd9; B = 8'd0; opcode = 4'b0011; #20;
        $display("DEC:  %d - 1 = %d", A, result);

        // MUL → 4 x 3 = 12
        A = 8'd4; B = 8'd3; opcode = 4'b0100; #20;
        $display("MUL:  %d x %d = %d", A, B, result);

        // AND
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1000; #20;
        $display("AND:  %b & %b = %b", A, B, result);

        // OR
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1001; #20;
        $display("OR:   %b | %b = %b", A, B, result);

        // XOR
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1010; #20;
        $display("XOR:  %b ^ %b = %b", A, B, result);

        // XNOR
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1011; #20;
        $display("XNOR: %b", result);

        // NOT
        A = 8'b11001100; opcode = 4'b1100; #20;
        $display("NOT:  ~%b = %b", A, result);

        // NAND
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1101; #20;
        $display("NAND: %b", result);

        // NOR
        A = 8'b11001100; B = 8'b10101010; opcode = 4'b1110; #20;
        $display("NOR:  %b", result);

        // SHR
        A = 8'b11001100; opcode = 4'b1111; #20;
        $display("SHR:  %b >> 1 = %b", A, result);

        // ZERO FLAG TEST → 5 - 5 = 0
        A = 8'd5; B = 8'd5; opcode = 4'b0001; #20;
        $display("ZERO FLAG: %d - %d = %d, ZF = %b",
                  A, B, result, zero_flag);

        // CARRY FLAG TEST → 255 + 1
        A = 8'd255; B = 8'd1; opcode = 4'b0000; #20;
        $display("CARRY FLAG: 255+1 = %d, CF = %b",
                  result, carry_flag);

        $display("ALL TESTS DONE!");
        $finish;
    end

endmodule