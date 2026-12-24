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

        for (int i = 0; i < NUM_TXN; i++) begin

            cgen = new();

            case(i)

                0: begin cgen.load = 1; cgen.en = 0; cgen.d = 0;  end
                1: begin cgen.load = 1; cgen.en = 1; cgen.d = 7;  end
                2: begin cgen.load = 1; cgen.en = 0; cgen.d = 15; end
                3: begin cgen.load = 0; cgen.en = 1; cgen.d = 0;  end // 15 -> 0
                4: begin cgen.load = 0; cgen.en = 0; cgen.d = 0;  end // hold
                5: begin cgen.load = 0; cgen.en = 1; cgen.d = 0;  end // 0 -> 1

                default: begin

                    assert(this.randomize())
                    else $fatal(1, "Operation randomization failed");

                    case(op)
                        LOAD:
                            assert(cgen.randomize() with { load == 1; })
                            else $fatal(1, "LOAD failed");
                        UPCOUNT:
                            assert(cgen.randomize() with { load == 0; en == 1; })
                            else $fatal(1, "UPCOUNT failed");
                        HOLD:
                            assert(cgen.randomize() with { load == 0; en == 0; })
                            else $fatal(1, "HOLD failed");
                    endcase

                end

            endcase

            cgen2cdriv.put(cgen);

        end

    endtask

endclass
