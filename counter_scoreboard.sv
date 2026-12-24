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

        repeat(NUM_TXN) begin

            cmon2cscb.get(cscb);

            if(cscb.load)    expected = cscb.d;
            else if(cscb.en) expected = expected + 1'b1;

            if(expected === cscb.q)
                pass_count++;
            else begin
                fail_count++;
                $display("%0t [FAIL] Actual=%0d Expected=%0d",
                         $time, cscb.q, expected);
            end

        end

        $display("\nSCOREBOARD SUMMARY");
        $display("PASS = %0d", pass_count);
        $display("FAIL = %0d", fail_count);

        if(fail_count != 0) $error("COUNTER VERIFICATION FAILED");
        else                $display("COUNTER VERIFICATION PASSED");

    endtask

endclass
