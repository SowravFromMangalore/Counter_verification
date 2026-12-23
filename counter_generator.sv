`include "counter_transaction.sv"

class counter_generator;

    typedef enum {LOAD, UPCOUNT, HOLD} operation;

    rand operation op;

    counter_transaction cgen;
    mailbox cgen2cdriv;

    function new(mailbox mbox);
        this.cgen2cdriv = mbox;
    endfunction

    task main();

        for (int i = 0; i < 20; i++) begin

            cgen = new();

            // First six directed transactions
            case(i)

                // LOAD: Q = 0
                0: begin
                    cgen.load = 1;
                    cgen.en   = 0;
                    cgen.d    = 0;
                end

                // LOAD: Q = 7
                1: begin
                    cgen.load = 1;
                    cgen.en   = 1;
                    cgen.d    = 7;
                end

                // LOAD: Q = 15
                2: begin
                    cgen.load = 1;
                    cgen.en   = 0;
                    cgen.d    = 15;
                end

                // UPCOUNT: 15 -> 0 (overflow)
                3: begin
                    cgen.load = 0;
                    cgen.en   = 1;
                    cgen.d    = 0;
                end

                // HOLD: Q remains 0
                4: begin
                    cgen.load = 0;
                    cgen.en   = 0;
                    cgen.d    = 0;
                end

                // UPCOUNT: 0 -> 1
                5: begin
                    cgen.load = 0;
                    cgen.en   = 1;
                    cgen.d    = 0;
                end

                // Remaining 14 transactions: random
                default: begin

                    assert(this.randomize())
                    else $fatal(1, "Operation randomization failed");

                    case(op)

                        LOAD: begin

                            assert(cgen.randomize() with {
                                load == 1;
                            })
                            else $fatal(1, "LOAD failed");

                        end

                        UPCOUNT: begin

                            assert(cgen.randomize() with {
                                load == 0;
                                en == 1;
                            })
                            else $fatal(1, "UPCOUNT failed");

                        end

                        HOLD: begin

                            assert(cgen.randomize() with {
                                load == 0;
                                en == 0;
                            })
                            else $fatal(1, "HOLD failed");

                        end

                    endcase

                end

            endcase

            cgen2cdriv.put(cgen);

        end

    endtask

endclass

