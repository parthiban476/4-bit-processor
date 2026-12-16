module memory_tb;

reg clk, reset, mem_read, mem_write;
reg [3:0] address, write_data;
wire [3:0] read_data;

memory uut (
    .clk(clk),
    .reset(reset),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .address(address),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("../simulation/memory.vcd");
    $dumpvars(0, memory_tb);

    clk = 0;
    reset = 1;
    mem_read = 0;
    mem_write = 0;
    address = 0;
    write_data = 0;

    #10;
    reset = 0;

    // Write data
    mem_write = 1;
    address = 4'd2;
    write_data = 4'b1010;
    #10;

    // Read data
    mem_write = 0;
    mem_read = 1;
    address = 4'd2;
    #10;

    $display("Memory Read Data = %b", read_data);

    $finish;
end

endmodule
