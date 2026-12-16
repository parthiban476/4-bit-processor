module memory (
    input clk,
    input reset,
    input mem_read,
    input mem_write,
    input [3:0] address,
    input [3:0] write_data,
    output reg [3:0] read_data
);

reg [3:0] mem [0:15];

integer i;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        for (i = 0; i < 16; i = i + 1)
            mem[i] <= 4'b0000;

        read_data <= 4'b0000;
    end
    else begin
        if (mem_write)
            mem[address] <= write_data;

        if (mem_read)
            read_data <= mem[address];
    end
end

endmodule
