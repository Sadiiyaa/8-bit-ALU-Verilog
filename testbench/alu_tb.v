`timescale 1ns/1ps

module alu_tb;

parameter WIDTH = 8;
localparam [WIDTH-1:0] UMAX = {WIDTH{1'b1}};

localparam [WIDTH-1:0] SMAX =
    {1'b0, {(WIDTH-1){1'b1}}};

localparam [WIDTH-1:0] SMIN =
    {1'b1, {(WIDTH-1){1'b0}}};

reg [WIDTH-1:0] A, B;
reg [3:0] opcode;

wire [WIDTH-1:0] result;
wire carry, zero, negative, overflow;

integer passed = 0;
integer failed = 0;
integer i, j;

alu #(.WIDTH(WIDTH)) dut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .negative(negative),
    .overflow(overflow)
);

// Self-checking task

task check;

    input [WIDTH-1:0] a, b;
    input [3:0] op;

    reg [WIDTH-1:0] expected;
    reg exp_carry, exp_overflow;
    reg exp_zero, exp_negative;

    reg signed [WIDTH:0] signed_result;
    reg signed [WIDTH:0] max_signed;
    reg signed [WIDTH:0] min_signed;

    begin

        A = a;
        B = b;
        opcode = op;

        expected = 0;
        exp_carry = 0;
        exp_overflow = 0;
        signed_result = 0;

        max_signed = {2'b00, {(WIDTH-1){1'b1}}};
        min_signed = {2'b11, {(WIDTH-1){1'b0}}};

        // Reference model

        case (op)

            4'd0: begin
                expected = a + b;
                exp_carry = (expected < a);
                signed_result = $signed(a) + $signed(b);
            end

            4'd1: begin
                expected = a - b;
                exp_carry = (a < b);
                signed_result = $signed(a) - $signed(b);
            end

            4'd2: expected = a & b;
            4'd3: expected = a | b;
            4'd4: expected = a ^ b;
            4'd5: expected = ~a;

            4'd6: begin
                expected = a * 2;
                exp_carry = a[WIDTH-1];
            end

            4'd7: begin
                expected = a / 2;
                exp_carry = a[0];
            end

            4'd8: expected = ~(a & b);
            4'd9: expected = ~(a | b);
            4'd10: expected = ~(a ^ b);

            4'd11: begin
                expected = a + 1'b1;
                exp_carry = (&a);
                signed_result = $signed(a) + 1;
            end

            4'd12: begin
                expected = a - 1'b1;
                exp_carry = (a == 0);
                signed_result = $signed(a) - 1;
            end

            4'd13: begin
                expected = a >> 1;
                expected[WIDTH-1] = a[WIDTH-1];
                exp_carry = a[0];
            end

            4'd14: begin
                expected = (a << 1);
                expected[0] = a[WIDTH-1];
                exp_carry = a[WIDTH-1];
            end

            4'd15: begin
                expected = (a >> 1);
                expected[WIDTH-1] = a[0];
                exp_carry = a[0];
            end

        endcase

        if (op == 0 || op == 1 ||
            op == 11 || op == 12)
            exp_overflow =
                (signed_result > max_signed) ||
                (signed_result < min_signed);

        exp_zero = (expected == 0);
        exp_negative = expected[WIDTH-1];

        #10;

        // Compare actual and expected outputs

        if (result === expected &&
            carry === exp_carry &&
            overflow === exp_overflow &&
            zero === exp_zero &&
            negative === exp_negative) begin

            passed = passed + 1;

        end
        else begin

            failed = failed + 1;

            $display("FAIL: OP=%d A=%h B=%h",
                     op, a, b);

            $display("Result: expected=%h actual=%h",
                     expected, result);

            $display("Expected C=%b Z=%b N=%b V=%b",
                     exp_carry, exp_zero,
                     exp_negative, exp_overflow);

            $display("Actual C=%b Z=%b N=%b V=%b",
                     carry, zero, negative, overflow);

        end
    end

endtask

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);

    // Directed testing (8-bit examples)

    check(255, 1, 0);
    check(128, 1, 1);
    check(10, 5, 2);
    check(10, 5, 3);
    check(10, 5, 4);
    check(10, 0, 5);
    check(128, 0, 6);
    check(11, 0, 7);
    check(10, 5, 8);
    check(10, 5, 9);
    check(10, 5, 10);
    check(127, 0, 11);
    check(128, 0, 12);
    check(128, 0, 13);
    check(129, 0, 14);
    check(129, 0, 15);

    // Randomized testing
    // 100 tests per opcode
    // Width-independent boundary tests

    check(UMAX, 1, 0);  // Unsigned carry
    check(SMAX, 1, 0);  // Signed overflow
    check(SMIN, SMIN, 0);
    check(0, 1, 1);     // Borrow
    check(SMIN, 1, 1);  // Signed underflow
    check(SMAX, SMAX, 1);
    check(UMAX, 0, 11); // Increment carry
    check(SMAX, 0, 11); // Increment overflow
    check(0, 0, 12);    // Decrement borrow
    check(SMIN, 0, 12); // Decrement overflow
    check(SMIN, 0, 6);  // Left shift carry
    check(SMIN, 0, 13); // Sign extension

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 100; j = j + 1) begin
            check($urandom, $urandom, i);
        end
    end
    
    $display("==========================");
    $display("ALU VERIFICATION SUMMARY");
    $display("ALU Width = %0d bits", WIDTH);
    $display("==========================");
    $display("Total Tests = %0d", passed + failed);
    $display("Passed      = %0d", passed);
    $display("Failed      = %0d", failed);

    if (failed == 0)
        $display("ALL TESTS PASSED");
    else
        $fatal(1, "VERIFICATION FAILED");

    $finish;

end

endmodule
