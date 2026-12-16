module processor_tb;

reg clk;
reg reset;
wire [3:0] result;
wire done;

processor uut (
    .clk(clk),
    .reset(reset),
    .result(result),
    .done(done)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("simulation/processor.vcd");
    $dumpvars(0, processor_tb);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #400;

    $display("----- PROCESSOR RESULTS -----");
    $display("Final Result = %d", result);
    $display("Done = %b", done);

    $display("----- REGISTER VALUES -----");
    $display("R0 = %d", uut.rf.registers[0]);
    $display("R1 = %d", uut.rf.registers[1]);
    $display("R2 = %d", uut.rf.registers[2]);
    $display("R3 = %d", uut.rf.registers[3]);

    $display("----- MEMORY VALUE -----");
    $display("Memory[2] = %d", uut.data_memory.mem[2]);

    $finish;
end

endmodule
