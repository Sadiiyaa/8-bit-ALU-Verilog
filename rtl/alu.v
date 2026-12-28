`timescale 1ns/1ps
module alu #(
    parameter WIDTH = 32
)(
    input [WIDTH-1:0] A, B,
    input [3:0] opcode,

    output reg [WIDTH-1:0] result,
    output reg carry,
    output reg overflow,
    output zero,
    output negative
);

// ALU logic
  
always @(*) begin

    result = 0;
    carry = 0;
    overflow = 0;

    case (opcode)

        // Addition
        4'b0000: begin
            {carry, result} = A + B;
            overflow = (A[WIDTH-1] == B[WIDTH-1]) &&
                       (result[WIDTH-1] != A[WIDTH-1]);
        end

        // Subtraction
        4'b0001: begin
            {carry, result} = A - B;
            overflow = (A[WIDTH-1] != B[WIDTH-1]) &&
                       (result[WIDTH-1] != A[WIDTH-1]);
        end

        // Increment
        4'b1011: begin
            {carry, result} = A + 1'b1;
            overflow = !A[WIDTH-1] && result[WIDTH-1];
        end

        // Decrement
        4'b1100: begin
            {carry, result} = A - 1'b1;
            overflow = A[WIDTH-1] && !result[WIDTH-1];
        end
        
        // Logical operations

        4'b0010: result = A & B;

        4'b0011: result = A | B;

        4'b0100: result = A ^ B;

        4'b0101: result = ~A;

        4'b1000: result = ~(A & B);

        4'b1001: result = ~(A | B);

        4'b1010: result = ~(A ^ B);
      

      
        
        // Logical Shift Left
        4'b0110: begin
            carry = A[WIDTH-1];
            result = A << 1;
        end

        // Logical Shift Right
        4'b0111: begin
            carry = A[0];
            result = A >> 1;
        end

        // Arithmetic Shift Right
        4'b1101: begin
            carry = A[0];
            result = $signed(A) >>> 1;
        end

        // Rotate Left
        4'b1110: begin
            carry = A[WIDTH-1];
            result = {A[WIDTH-2:0], A[WIDTH-1]};
        end

        // Rotate Right
        4'b1111: begin
            carry = A[0];
            result = {A[0], A[WIDTH-1:1]};
        end

        default: result = 0;

    endcase
end

assign zero = (result == 0);
assign negative = result[WIDTH-1];


endmodule

