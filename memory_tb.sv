`timescale 1ns/10ps

module memory_tb;

reg MemWr;
reg MemRd;
reg [5:0] Addr;

wire [63:0] DataBus;
reg [63:0] data_in;

assign DataBus = (MemWr) ? data_in : 64'bz;

memory uut (
    .DataBus(DataBus),
    .MemWr(MemWr),
    .MemRd(MemRd),
    .Addr(Addr)
);

initial begin

    // Initial values
    MemWr = 0;
    MemRd = 0;
    Addr = 6'b000000;
    data_in = 64'b0;

    #10;

    // WRITE operation
    MemWr = 1;
    MemRd = 0;
    Addr = 6'd10;
    data_in = 64'h123456789ABCDEF0;

    #10;

    // Stop writing
    MemWr = 0;

    #10;

    // READ operation
    MemRd = 1;
    Addr = 6'd10;

    #10;

    // Display read data
    $display("Read Data = %h", DataBus);

    #10;

    // Another WRITE
    MemWr = 1;
    MemRd = 0;
    Addr = 6'd20;
    data_in = 64'hABCDEF1234567890;

    #10;

    MemWr = 0;

    #10;

    // Read second location
    MemRd = 1;
    Addr = 6'd20;

    #10;

    $display("Read Data = %h", DataBus);

    #10;

    MemRd = 0;

    $finish;

end

initial begin
    $monitor("Time=%0t MemWr=%b MemRd=%b Addr=%d DataBus=%h",
             $time, MemWr, MemRd, Addr, DataBus);
end

endmodule
