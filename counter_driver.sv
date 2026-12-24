`include "counter_interface.sv"
`include "counter_generator.sv"

class counter_driver;

    counter_transaction cdriv;
    mailbox cgen2cdriv;
    virtual counter_if vif;

    function new(mailbox mbox, virtual counter_if vif);
        this.cgen2cdriv = mbox;
        this.vif = vif;
    endfunction

    task main();

        @(negedge vif.rst);   // wait for reset release

        repeat(NUM_TXN) begin
            cgen2cdriv.get(cdriv);
            vif.load = cdriv.load;
            vif.en   = cdriv.en;
            vif.d    = cdriv.d;
            @(negedge vif.clk);
        end

        vif.load = 0;
        vif.en   = 0;

    endtask

endclass
