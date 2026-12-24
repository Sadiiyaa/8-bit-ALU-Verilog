module alu_8bit (
    input [7:0] A, B,
    input [2:0] opcode,
    output reg [7:0] result,
    output reg carry,
    output zero
);

always @(*) begin
    result = 8'b0;
    carry = 1'b0;

    case (opcode)
        3'b000: {carry, result} = A + B;
        3'b001: {carry, result} = A - B;
        3'b010: result = A & B;
        3'b011: result = A | B;
        3'b100: result = A ^ B;
        3'b101: result = ~A;
        3'b110: {carry, result} = {A, 1'b0};
        3'b111: begin
            result = A >> 1;
            carry = A[0];
        end
        default: result = 8'b0;
    endcase
end

assign zero = (result == 8'b0);

endmodule
