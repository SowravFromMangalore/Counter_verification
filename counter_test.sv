`include "counter_environment.sv"

program test(counter_if intf);

    counter_environment env;

    // Asynchronous reset in the middle of counting
    task reset_check();

        @(negedge intf.clk);
        intf.load = 1;
        intf.d    = 9;

        @(negedge intf.clk);
        intf.load = 0;
        intf.en   = 1;

        @(posedge intf.clk);
        #2;                 // between clock edges
        top.rst = 1;
        #1;

        if(intf.q === 4'd0) $display("ASYNC RESET CHECK PASSED");
        else                $error("ASYNC RESET CHECK FAILED: q=%0d", intf.q);

        top.rst = 0;
        intf.en = 0;

    endtask

    initial begin
        env = new(intf);
        env.run();
        reset_check();
        $display("ENVIRONMENT EXECUTION COMPLETED");
    end

endprogram
