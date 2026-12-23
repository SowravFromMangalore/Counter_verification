`include "counter_transaction.sv"
`include "counter_interface.sv"

class counter_driver;

    counter_transaction cdriv;

    mailbox cgen2cdriv;

    virtual counter_if vif;

    function new(mailbox mbox, virtual counter_if vif);

        this.cgen2cdriv = mbox;
        this.vif = vif;

    endfunction

    task main();

        repeat(20) begin

            cgen2cdriv.get(cdriv);

            @(negedge vif.clk);

            vif.load = cdriv.load;
            vif.en   = cdriv.en;
            vif.d    = cdriv.d;

        end

        @(negedge vif.clk);

        vif.load = 0;
        vif.en   = 0;

    endtask

endclass
