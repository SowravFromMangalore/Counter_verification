`include "counter_generator.sv"
`include "counter_driver.sv"
`include "counter_monitor.sv"
`include "counter_scoreboard.sv"

class counter_environment;

    counter_generator gen;
    counter_driver driv;
    counter_monitor mon;
    counter_scoreboard scb;

    mailbox cgen2cdriv;
    mailbox cmon2cscb;

    virtual counter_if vif;

    function new(virtual counter_if vif);

        this.vif = vif;

        // Mailbox creation
        cgen2cdriv = new();
        cmon2cscb = new();

        // Component instantiation
        gen  = new(cgen2cdriv);
        driv = new(cgen2cdriv, vif);
        mon  = new(cmon2cscb, vif);
        scb  = new(cmon2cscb);

    endfunction

    task run();

        fork

            gen.main();

            driv.main();

            mon.main();

            scb.main();

        join

        $display("\n--------------------------------");
        $display("ENVIRONMENT EXECUTION COMPLETED");
        $display("--------------------------------");

    endtask

endclass
