module register_file_tb;

reg clk, reset, write_enable;
reg [1:0] read_addr1, read_addr2, write_addr;
reg [3:0] write_data;

wire [3:0] read_data1, read_data2;

register_file uut (
    .clk(clk),
    .reset(reset),
    .write_enable(write_enable),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("../simulation/register_file.vcd");
    $dumpvars(0, register_file_tb);

    clk = 0;
    reset = 1;
    write_enable = 0;
    #10;

    reset = 0;

    write_enable = 1;
    write_addr = 2'b00;
    write_data = 4'b1010;
    #10;

    write_addr = 2'b01;
    write_data = 4'b1100;
    #10;

    write_enable = 0;
    read_addr1 = 2'b00;
    read_addr2 = 2'b01;
    #10;

    $display("Register 0 = %b", read_data1);
    $display("Register 1 = %b", read_data2);

    $finish;
end

endmodule
