
`timescale 1ns/10ps

module memory (DataBus, MemWr, MemRd, Addr);

input [63:0] DataBus;
input MemWr;
input MemRd;
input [5:0] Addr;

reg [63:0] datareg;
reg [63:0] Mem [0:63];   // memory declaration

initial begin
    $readmemh("input.txt", Mem);
    $display($time, "Ms data write process done");
end

always @(MemWr or MemRd or Addr or datareg)
begin
    if (MemWr == 1'b1 && MemRd == 1'b0)
    begin
        Mem[Addr] = datareg;
        datareg = 64'bzzzzzzzzzzzzzzzz;
    end

    else if (MemRd == 1'b1)
    begin
        datareg = Mem[Addr];

        $display($time, "Ms data read Address=%d",
                 Addr);

        $display($time, "Ms data bus data = %h", DataBus);
    end

    else
        datareg = 64'bzzzzzzzzzzzzzzzz;
end



assign DataBus = datareg;

endmodule