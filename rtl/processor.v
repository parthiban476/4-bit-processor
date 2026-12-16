
module processor (
    input clk,
    input reset,
    output reg [3:0] result,
    output reg done
);

reg [2:0] pc;
reg [2:0] state;
reg [15:0] instruction;
reg [15:0] instruction_memory [0:5];

wire reg_write, mem_read, mem_write;
wire [1:0] alu_opcode;

wire [3:0] read_data1, read_data2;
wire [3:0] alu_result, mem_read_data;

reg rf_write_enable;
reg [1:0] rf_write_addr;
reg [3:0] rf_write_data;

reg memory_read_enable;
reg memory_write_enable;

wire [3:0] memory_write_data;

assign memory_write_data = read_data1;

// Register File
register_file rf (
    .clk(clk),
    .reset(reset),
    .write_enable(rf_write_enable),
    .read_addr1(instruction[9:8]),
    .read_addr2(instruction[7:6]),
    .write_addr(rf_write_addr),
    .write_data(rf_write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// Control Unit
control_unit cu (
    .instruction(instruction[15:12]),
    .reg_write(reg_write),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .alu_opcode(alu_opcode)
);

// ALU
alu alu_unit (
    .A(read_data1),
    .B(read_data2),
    .opcode(alu_opcode),
    .result(alu_result),
    .carry()
);

// Data Memory
memory data_memory (
    .clk(clk),
    .reset(reset),
    .mem_read(memory_read_enable),
    .mem_write(memory_write_enable),
    .address(instruction[5:2]),
    .write_data(memory_write_data),
    .read_data(mem_read_data)
);

// Register and Memory control
always @(*) begin
    rf_write_enable = 0;
    rf_write_addr = instruction[11:10];
    rf_write_data = alu_result;

    memory_read_enable = 0;
    memory_write_enable = 0;

    if (state == 0) begin
        rf_write_enable = 1;
        rf_write_addr = 2'b00;
        rf_write_data = 4'd5;
    end

    if (state == 1) begin
        rf_write_enable = 1;
        rf_write_addr = 2'b01;
        rf_write_data = 4'd3;
    end

    if (state == 4) begin
        if (reg_write && !mem_read) begin
            rf_write_enable = 1;
            rf_write_addr = instruction[11:10];
            rf_write_data = alu_result;
        end

        if (mem_read)
            memory_read_enable = 1;

        if (mem_write)
            memory_write_enable = 1;
    end

    if (state == 5 && mem_read) begin
        rf_write_enable = 1;
        rf_write_addr = instruction[11:10];
        rf_write_data = mem_read_data;
    end
end

// Instruction Memory
initial begin
    instruction_memory[0] = 16'b0001_10_00_01_0000_00; // ADD
    instruction_memory[1] = 16'b0010_11_10_01_0000_00; // SUB
    instruction_memory[2] = 16'b0011_00_10_11_0000_00; // AND
    instruction_memory[3] = 16'b0100_01_00_11_0000_00; // OR
    instruction_memory[4] = 16'b0110_00_01_00_0010_00; // STORE
    instruction_memory[5] = 16'b0101_10_00_00_0010_00; // LOAD
end

// Processor FSM
always @(posedge clk or posedge reset) begin
    if (reset) begin
        pc <= 0;
        state <= 0;
        instruction <= 0;
        result <= 0;
        done <= 0;
    end
    else begin
        case (state)

            0: state <= 1;

            1: state <= 2;

            2: begin
                instruction <= instruction_memory[pc];
                state <= 3;
            end

            3: state <= 4;

            4: begin
                if (mem_read) begin
                    state <= 5;
                end
                else begin
                    if (reg_write)
                        result <= alu_result;

                    if (pc == 5) begin
                        done <= 1;
                        state <= 6;
                    end
                    else begin
                        pc <= pc + 1;
                        state <= 2;
                    end
                end
            end

            5: begin
                result <= mem_read_data;

                if (pc == 5) begin
                    done <= 1;
                    state <= 6;
                end
                else begin
                    pc <= pc + 1;
                    state <= 2;
                end
            end

            default: begin
                done <= 1;
            end

        endcase
    end
end

endmodule

