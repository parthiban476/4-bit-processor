module control_unit (
    input [3:0] instruction,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg [1:0] alu_opcode
);

always @(*) begin
    reg_write = 0;
    mem_read = 0;
    mem_write = 0;
    alu_opcode = 2'b00;

    case (instruction)
        4'b0001: begin
            reg_write = 1;
            alu_opcode = 2'b00;
        end

        4'b0010: begin
            reg_write = 1;
            alu_opcode = 2'b01;
        end

        4'b0011: begin
            reg_write = 1;
            alu_opcode = 2'b10;
        end

        4'b0100: begin
            reg_write = 1;
            alu_opcode = 2'b11;
        end

        4'b0101: begin
            mem_read = 1;
            reg_write = 1;
        end

        4'b0110: begin
            mem_write = 1;
        end

        default: begin
            reg_write = 0;
            mem_read = 0;
            mem_write = 0;
            alu_opcode = 2'b00;
        end
    endcase
end

endmodule
