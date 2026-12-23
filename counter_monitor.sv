`include "counter_transaction.sv"
`include "counter_interface.sv"
`include "counter_coverage.sv"

class counter_monitor;

    counter_transaction cmon;

    mailbox cmon2cscb;

    virtual counter_if vif;

    counter_cg cg;

    function new(mailbox mbox, virtual counter_if vif);

        this.cmon2cscb = mbox;
        this.vif = vif;

        cg = new();

    endfunction

    task main();

        int count = 0;

        while(count < 20) begin

            @(posedge vif.clk);
            #1;

            if(!vif.rst) begin

                cmon = new();

                cmon.d    = vif.d;
                cmon.load = vif.load;
                cmon.en   = vif.en;
                cmon.q    = vif.q;

                // Sample functional coverage
                cg.sample(vif.load, vif.en, vif.q);

                $display(
                    "%0t SAMPLE: load=%0b en=%0b d=%0d q=%0d",
                    $time, vif.load, vif.en, vif.d, vif.q
                );

                // Send observed transaction to scoreboard
                cmon2cscb.put(cmon);

                count++;

            end

        end

        // Coverage report
        $display("\n--------------------------------");
        $display("FUNCTIONAL COVERAGE REPORT");
        $display("--------------------------------");

        $display("Overall Coverage = %0.2f%%",
                 cg.get_coverage());

        $display("Load Coverage = %0.2f%%",
                 cg.cp_load.get_coverage());

        $display("Enable Coverage = %0.2f%%",
                 cg.cp_en.get_coverage());

        $display("Output Coverage = %0.2f%%",
                 cg.cp_q.get_coverage());

        $display("Cross Coverage = %0.2f%%",
                 cg.load_en_cross.get_coverage());

        $display("--------------------------------");

    endtask

endclass
