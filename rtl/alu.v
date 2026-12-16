module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [1:0] opcode,
    output reg [3:0] result,
    output reg carry
);

always @(*) begin
    carry = 0;

    case (opcode)
        2'b00: {carry, result} = A + B;
        2'b01: result = A - B;
        2'b10: result = A & B;
        2'b11: result = A | B;
        default: result = 4'b0000;
    endcase
end

endmodule
