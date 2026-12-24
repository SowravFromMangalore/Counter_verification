`include "counter_interface.sv"
`include "counter_dut.sv"
`include "counter_test.sv"

module top;

    logic clk;
    logic rst;

    counter_if intf(clk, rst);
    counter_dut dut(intf);
    test test_inst(intf);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        intf.load = 0;
        intf.en   = 0;
        intf.d    = 0;
        rst = 1;
        repeat(2) @(posedge clk);
        @(negedge clk);
        rst = 0;
    end

endmodule
