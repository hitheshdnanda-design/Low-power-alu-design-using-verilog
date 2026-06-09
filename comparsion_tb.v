module comparison_tb;

    reg [7:0] A, B;
    reg [3:0] opcode;
    reg clk, enable;

    wire [7:0] result_normal;
    wire [7:0] result_lp;
    wire zf_n, cf_n, zf_lp, cf_lp;

    // Counter variables
    integer normal_count;
    integer lp_count;

    // Normal ALU
    alu_normal NORMAL(
        .A(A), .B(B),
        .opcode(opcode),
        .clk(clk),
        .result(result_normal),
        .zero_flag(zf_n),
        .carry_flag(cf_n)
    );

    // Low Power ALU
    alu_lowpower LOWPOWER(
        .A(A), .B(B),
        .opcode(opcode),
        .clk(clk),
        .enable(enable),
        .result(result_lp),
        .zero_flag(zf_lp),
        .carry_flag(cf_lp)
    );

    // Clock
    initial clk = 0;
    always #10 clk = ~clk;

    // Count switching
    initial begin
        normal_count = 0;
        lp_count = 0;
    end

    always @(result_normal)
        normal_count = normal_count + 1;

    always @(result_lp)
        lp_count = lp_count + 1;

    // Test cases
    initial begin
        enable = 1;

        A=8'd15;  B=8'd10; opcode=4'b0000; #20;
        A=8'd20;  B=8'd5;  opcode=4'b0001; #20;
        A=8'd7;   B=8'd0;  opcode=4'b0010; #20;
        A=8'd9;   B=8'd0;  opcode=4'b0011; #20;
        A=8'd4;   B=8'd3;  opcode=4'b0100; #20;
        A=8'b11001100; B=8'b10101010;
                       opcode=4'b1000; #20;
        A=8'b11001100; B=8'b10101010;
                       opcode=4'b1001; #20;
        A=8'b11001100; B=8'b10101010;
                       opcode=4'b1010; #20;

        // Enable OFF → Low power stops!
        // Normal ALU keeps switching!
        enable = 0;
        A=8'd100; B=8'd50; opcode=4'b0000; #20;
        A=8'd200; B=8'd30; opcode=4'b0001; #20;
        A=8'd50;  B=8'd25; opcode=4'b0100; #20;
        A=8'd75;  B=8'd10; opcode=4'b1000; #20;

        // Enable back ON
        enable = 1;
        A=8'd7; B=8'd2; opcode=4'b1000; #20;
        A=8'd5; B=8'd5; opcode=4'b0001; #20;

        #20;
        // Print Report
        $display("================================");
        $display("   POWER COMPARISON REPORT      ");
        $display("================================");
        $display("Normal ALU  switches : %d",
                  normal_count);
        $display("Low Power   switches : %d",
                  lp_count);
        $display("Switching reduced by : %d%%",
                  ((normal_count-lp_count)*100)
                  /normal_count);
        $display("--------------------------------");
        $display("Normal ALU  power : ~%d mW",
                  normal_count/2);
        $display("Low Power   power : ~%d mW",
                  lp_count/2);
        $display("Power saved       : %d%%",
                  ((normal_count-lp_count)*100)
                  /normal_count);
        $display("================================");

        $finish;
    end

endmodule