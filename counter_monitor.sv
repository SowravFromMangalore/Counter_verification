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
        bit [3:0] prev_q = 0;
        bit rollover;

        while(count < NUM_TXN) begin

            @(posedge vif.clk);
            #1;

            if(!vif.rst) begin

                cmon = new();
                cmon.d    = vif.d;
                cmon.load = vif.load;
                cmon.en   = vif.en;
                cmon.q    = vif.q;

                rollover = (prev_q == 15) && !vif.load && vif.en && (vif.q == 0);
                prev_q   = vif.q;

                cg.sample(vif.load, vif.en, vif.q, rollover);
                cmon2cscb.put(cmon);
                count++;

            end

        end

        $display("\nFUNCTIONAL COVERAGE REPORT");
        $display("Overall Coverage  = %0.2f%%", cg.get_coverage());
        $display("Load Coverage     = %0.2f%%", cg.cp_load.get_coverage());
        $display("Enable Coverage   = %0.2f%%", cg.cp_en.get_coverage());
        $display("Output Coverage   = %0.2f%%", cg.cp_q.get_coverage());
        $display("Rollover Coverage = %0.2f%%", cg.cp_roll.get_coverage());
        $display("Cross Coverage    = %0.2f%%", cg.load_en_cross.get_coverage());

    endtask

endclass
