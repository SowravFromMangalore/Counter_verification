`include "counter_interface.sv"
`include "counter_dut.sv"
`include "counter_test.sv"

module top;

    logic clk;
    logic rst;

    // Interface
    counter_if intf(clk, rst);

    // DUT
    counter_dut dut(intf);

    // Test
    test test_inst(intf);

    // Clock generation
    initial begin

        clk = 0;

        forever #5 clk = ~clk;

    end

    // Reset generation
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
