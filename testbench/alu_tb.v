`timescale 1ns/1ps

module alu_tb;

reg [7:0] A, B;
reg [2:0] opcode;

wire [7:0] result;
wire carry, zero;

integer passed = 0;
integer failed = 0;

alu_8bit dut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero)
);

task check;
    input [7:0] a, b;
    input [2:0] op;
    input [7:0] expected;
    input expected_carry;

    begin
        A = a;
        B = b;
        opcode = op;
        #10;

        if (result === expected &&
            carry === expected_carry &&
            zero === (expected == 0)) begin
            passed = passed + 1;
            $display("PASS: A=%d B=%d OP=%b Result=%d Carry=%b Zero=%b",
                     A, B, opcode, result, carry, zero);
        end
        else begin
            failed = failed + 1;
            $display("FAIL: OP=%b Expected=%d Actual=%d",
                     opcode, expected, result);
        end
    end
endtask

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);

    // Basic operations
    check(10, 5, 3'b000, 15, 0);
    check(10, 5, 3'b001, 5, 0);
    check(10, 5, 3'b010, 0, 0);
    check(10, 5, 3'b011, 15, 0);
    check(10, 5, 3'b100, 15, 0);
    check(10, 0, 3'b101, 245, 0);
    check(10, 0, 3'b110, 20, 0);
    check(10, 0, 3'b111, 5, 0);

    // Edge cases
    check(255, 1, 3'b000, 0, 1);
    check(5, 10, 3'b001, 251, 1);
    check(25, 25, 3'b001, 0, 0);
    check(128, 0, 3'b110, 0, 1);
    check(11, 0, 3'b111, 5, 1);

    $display("-------------------------");
    $display("Passed = %0d", passed);
    $display("Failed = %0d", failed);
    $finish;
end

endmodule
