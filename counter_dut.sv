`include "counter_interface.sv"

module counter_dut(counter_if.dut intf);

    always_ff @(posedge intf.clk or posedge intf.rst) begin

        if (intf.rst)
            intf.q <= 4'b0000;

        else if (intf.load)
            intf.q <= intf.d;

        else if (intf.en)
            intf.q <= intf.q + 1'b1;

    end

endmodule
