module control_unit_tb;

reg [3:0] instruction;
wire reg_write, mem_read, mem_write;
wire [1:0] alu_opcode;

control_unit uut (
    .instruction(instruction),
    .reg_write(reg_write),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .alu_opcode(alu_opcode)
);

initial begin
    $dumpfile("../simulation/control_unit.vcd");
    $dumpvars(0, control_unit_tb);

    instruction = 4'b0001;
    #10;
    $display("ADD: reg_write=%b, alu_opcode=%b", reg_write, alu_opcode);

    instruction = 4'b0010;
    #10;
    $display("SUB: reg_write=%b, alu_opcode=%b", reg_write, alu_opcode);

    instruction = 4'b0011;
    #10;
    $display("AND: reg_write=%b, alu_opcode=%b", reg_write, alu_opcode);

    instruction = 4'b0100;
    #10;
    $display("OR: reg_write=%b, alu_opcode=%b", reg_write, alu_opcode);

    instruction = 4'b0101;
    #10;
    $display("LOAD: mem_read=%b, reg_write=%b", mem_read, reg_write);

    instruction = 4'b0110;
    #10;
    $display("STORE: mem_write=%b", mem_write);

    $finish;
end

endmodule
