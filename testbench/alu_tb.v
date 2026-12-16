module alu_tb;

reg [3:0] A, B;
reg [1:0] opcode;
wire [3:0] result;
wire carry;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry)
);

initial begin
    $dumpfile("../simulation/alu.vcd");
    $dumpvars(0, alu_tb);

    A = 4'd5; B = 4'd3; opcode = 2'b00;
    #10;
    $display("ADD: %d + %d = %d, Carry=%b", A, B, result, carry);

    A = 4'd9; B = 4'd4; opcode = 2'b01;
    #10;
    $display("SUB: %d - %d = %d", A, B, result);

    A = 4'b1100; B = 4'b1010; opcode = 2'b10;
    #10;
    $display("AND: %b", result);

    A = 4'b1100; B = 4'b1010; opcode = 2'b11;
    #10;
    $display("OR: %b", result);

    $finish;
end

endmodule
