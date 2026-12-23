interface counter_if(input logic clk, rst);

    logic [3:0] d;
    logic load;
    logic en;
    logic [3:0] q;

    modport dut(
        input clk, rst, load, en, d,
        output q
    );

endinterface
