`include "counter_transaction.sv"

class counter_scoreboard;

    counter_transaction cscb;

    mailbox cmon2cscb;

    bit [3:0] expected;

    int pass_count = 0;
    int fail_count = 0;

    function new(mailbox mbox);

        this.cmon2cscb = mbox;

    endfunction

    task main();

        expected = 0;

        repeat(20) begin

            cmon2cscb.get(cscb);

            // Reference model
            if(cscb.load)
                expected = cscb.d;

            else if(cscb.en)
                expected = expected + 1'b1;

            // Compare expected and actual output
            if(expected === cscb.q) begin

                pass_count++;

                $display(
                    "%0t [PASS] Actual=%0d Expected=%0d",
                    $time, cscb.q, expected
                );

            end
            else begin

                fail_count++;

                $display(
                    "%0t [FAIL] Actual=%0d Expected=%0d",
                    $time, cscb.q, expected
                );

            end

        end

        // Scoreboard summary
        $display("\n--------------------------------");
        $display("SCOREBOARD SUMMARY");
        $display("--------------------------------");

        $display("PASS = %0d", pass_count);
        $display("FAIL = %0d", fail_count);

        $display("--------------------------------");

        if(fail_count != 0)
            $error("COUNTER VERIFICATION FAILED");
        else
            $display("COUNTER VERIFICATION PASSED");

    endtask

endclass
